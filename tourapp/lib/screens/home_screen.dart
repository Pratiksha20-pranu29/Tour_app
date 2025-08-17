import 'package:flutter/material.dart';
import '../models/tour_model.dart';
import '../data/dummy_data.dart';
import 'tour_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _budget = 10000;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _showFavoritesOnly = false;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _showFilters = false;

  final List<Map<String, dynamic>> popularDestinations = [
    {
      'name': 'Goa',
      'image':
          'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=500&auto=format&fit=crop',
      'category': 'Beach',
      'location': 'Goa, India',
    },
    {
      'name': 'Manali',
      'image':
          'https://images.unsplash.com/photo-1587474260584-136574528ed5?w=500&auto=format&fit=crop',
      'category': 'Mountain',
      'location': 'Manali, India',
    },
    {
      'name': 'Kerala',
      'image':
          'https://images.unsplash.com/photo-1580100586934-0bdc17b320a8?w=500&auto=format&fit=crop',
      'category': 'Nature',
      'location': 'Kerala, India',
    },
    {
      'name': 'Rajasthan',
      'image':
          'https://images.unsplash.com/photo-1532386233008-35e82a1205e4?w=500&auto=format&fit=crop',
      'category': 'Heritage',
      'location': 'Rajasthan, India',
    },
    {
      'name': 'Tamil Nadu',
      'image':
          'https://images.unsplash.com/photo-1598940603846-a1edd0ef5274?w=500&auto=format&fit=crop',
      'category': 'Heritage',
      'location': 'Tamil Nadu, India',
    },
    {
      'name': 'Coorg',
      'image':
          'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=500&auto=format&fit=crop',
      'category': 'Mountain',
      'location': 'Coorg, India',
    },
    {
      'name': 'Mysore',
      'image':
          'https://images.unsplash.com/photo-1590664863685-a99ef05e9f61?w=500&auto=format&fit=crop',
      'category': 'Heritage',
      'location': 'Mysore, India',
    },
    {
      'name': 'Agra',
      'image':
          'https://images.unsplash.com/photo-1524492412937-b33874b7b7f6?w=500&auto=format&fit=crop',
      'category': 'Heritage',
      'location': 'Agra, India',
    },
    {
      'name': 'Ranthambore',
      'image':
          'https://images.unsplash.com/photo-1557050543-4d5f4e07ef46?w=500&auto=format&fit=crop',
      'category': 'Wildlife',
      'location': 'Ranthambore, India',
    },
    {
      'name': 'Shimla',
      'image':
          'https://images.unsplash.com/photo-1566438480900-0609be27a4be?w=500&auto=format&fit=crop',
      'category': 'Mountain',
      'location': 'Shimla, India',
    },
    {
      'name': 'Andaman',
      'image':
          'https://images.unsplash.com/photo-1589330694653-ded6df03f754?w=500&auto=format&fit=crop',
      'category': 'Beach',
      'location': 'Andaman, India',
    },
    {
      'name': 'Ladakh',
      'image':
          'https://images.unsplash.com/photo-1581772136271-1d7b20a0a3a8?w=500&auto=format&fit=crop',
      'category': 'Adventure',
      'location': 'Ladakh, India',
    },
  ];

  final List<String> allCategories = [
    'All',
    'Beach',
    'Mountain',
    'Heritage', // Changed from 'Historical'
    'Adventure',
    'Wildlife',
    'Nature',
  ];

  List<Tour> get _filteredTours {
    return dummyTours.where((tour) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          tour.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          tour.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          tour.location.toLowerCase().contains(_searchQuery.toLowerCase());

      final withinBudget = tour.price <= _budget;

      final withinDate =
          (_startDate == null || !tour.startDate.isBefore(_startDate!)) &&
          (_endDate == null || !tour.endDate.isAfter(_endDate!));

      final matchesFavorites = !_showFavoritesOnly || tour.isFavorite;
      final matchesCategory =
          _selectedCategory == 'All' ||
          tour.category.toLowerCase() == _selectedCategory.toLowerCase();

      return matchesSearch &&
          withinBudget &&
          withinDate &&
          matchesFavorites &&
          matchesCategory;
    }).toList();
  }

  Future<void> _selectDate(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? (_startDate ?? DateTime.now())
          : (_endDate ?? DateTime.now().add(const Duration(days: 7))),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
          if (_endDate != null && _endDate!.isBefore(picked)) {
            _endDate = picked.add(const Duration(days: 3));
          }
        } else {
          _endDate = picked;
          if (_startDate != null && _startDate!.isAfter(picked)) {
            _startDate = picked.subtract(const Duration(days: 3));
          }
        }
      });
    }
  }

  void _toggleFavorite(String id) {
    setState(() {
      final index = dummyTours.indexWhere((tour) => tour.id == id);
      if (index != -1) {
        dummyTours[index].isFavorite = !dummyTours[index].isFavorite;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              dummyTours[index].isFavorite
                  ? 'Added to favorites'
                  : 'Removed from favorites',
            ),
            duration: const Duration(seconds: 1),
          ),
        );
      }
    });
  }

  void _resetFilters() {
    setState(() {
      _budget = 10000;
      _startDate = null;
      _endDate = null;
      _showFavoritesOnly = false;
      _searchQuery = '';
      _selectedCategory = 'All';
      _showFilters = false;
    });
  }

  Widget _buildPopularDestinationCard(Map<String, dynamic> destination) {
    return GestureDetector(
      onTap: () => _handleDestinationTap(
        destination['name'],
        destination['category'],
        destination['location'],
      ),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Image.network(
                destination['image'],
                width: 150,
                height: 100,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 150,
                    height: 100,
                    color: Colors.grey[200],
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 150,
                    height: 100,
                    color: Colors.grey[200],
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image, color: Colors.grey),
                        Text(
                          'Image not available',
                          style: TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        // ignore: deprecated_member_use
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Text(
                    destination['name'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTourCard(Tour tour, BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TourDetailScreen(tour: tour),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  tour.imageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey[200],
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey[200],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.broken_image, color: Colors.grey),
                          Text(
                            'Image not available',
                            style: TextStyle(fontSize: 10),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            tour.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            tour.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: tour.isFavorite
                                ? theme.colorScheme.error
                                : theme.colorScheme.onSurface,
                            size: 20,
                          ),
                          onPressed: () => _toggleFavorite(tour.id),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 14,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(tour.location, style: theme.textTheme.bodySmall),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          '${tour.rating} (${tour.totalReviews})',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${tour.endDate.difference(tour.startDate).inDays} days',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            Text(
                              tour.category,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '₹${tour.price}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleDestinationTap(String name, String category, String location) {
    setState(() {
      _searchQuery = location;
      _selectedCategory = category;
      _showFilters = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredTours = _filteredTours;
    final hasTours = filteredTours.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _searchQuery.isNotEmpty
              ? 'Tours in $_searchQuery'
              : 'Tour Recommendations',
        ),
        actions: [
          IconButton(
            icon: Icon(
              _showFavoritesOnly ? Icons.favorite : Icons.favorite_border,
              color: _showFavoritesOnly ? theme.colorScheme.error : null,
            ),
            onPressed: () {
              setState(() {
                _showFavoritesOnly = !_showFavoritesOnly;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Search Tours',
                    hintText: 'Search by destination, category...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                      if (value.isEmpty) _selectedCategory = 'All';
                    });
                  },
                ),
              ),
            ),

            SizedBox(
              height: 120,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Popular Destinations',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: popularDestinations.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildPopularDestinationCard(
                            popularDestinations[index],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Categories',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      itemCount: allCategories.length,
                      itemBuilder: (context, index) {
                        final category = allCategories[index];
                        final hasToursInCategory =
                            category == 'All' ||
                            dummyTours.any(
                              (tour) =>
                                  tour.category.toLowerCase() ==
                                  category.toLowerCase(),
                            );

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: _selectedCategory == category,
                            onSelected: hasToursInCategory
                                ? (selected) {
                                    setState(() {
                                      _selectedCategory = selected
                                          ? category
                                          : 'All';
                                      if (selected) _searchQuery = '';
                                    });
                                  }
                                : null,
                            // ignore: deprecated_member_use
                            selectedColor: Theme.of(
                              context,
                              // ignore: deprecated_member_use
                            ).colorScheme.primary.withOpacity(0.2),
                            labelStyle: TextStyle(
                              color: _selectedCategory == category
                                  ? Theme.of(context).colorScheme.primary
                                  : hasToursInCategory
                                  ? null
                                  : Colors.grey,
                            ),
                            // ignore: deprecated_member_use
                            disabledColor: Colors.grey.withOpacity(0.1),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            if (_showFilters)
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        'Filter Options',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Budget: ₹${_budget.toInt()}',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          Text(
                            'Max: ₹50,000',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      Slider(
                        min: 1000,
                        max: 50000,
                        divisions: 50,
                        value: _budget,
                        onChanged: (value) {
                          setState(() {
                            _budget = value;
                          });
                        },
                        activeColor: theme.colorScheme.primary,
                        // ignore: deprecated_member_use
                        inactiveColor: theme.colorScheme.primary.withOpacity(
                          0.3,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.calendar_today, size: 16),
                              label: Text(
                                _startDate == null
                                    ? 'Start Date'
                                    : '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}',
                              ),
                              onPressed: () => _selectDate(context, true),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: OutlinedButton.icon(
                              icon: const Icon(Icons.calendar_today, size: 16),
                              label: Text(
                                _endDate == null
                                    ? 'End Date'
                                    : '${_endDate!.day}/${_endDate!.month}/${_endDate!.year}',
                              ),
                              onPressed: () => _selectDate(context, false),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: _resetFilters,
                            child: const Text('Reset Filters'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: hasTours
                  ? ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: filteredTours.length,
                      itemBuilder: (ctx, index) {
                        final tour = filteredTours[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _buildTourCard(tour, context),
                        );
                      },
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.travel_explore,
                            size: 64,
                            // ignore: deprecated_member_use
                            color: theme.colorScheme.onSurface.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _selectedCategory == 'All'
                                ? 'No tours found matching your search'
                                : 'No ${_selectedCategory.toLowerCase()} tours available',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              // ignore: deprecated_member_use
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.6,
                              ),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          if (_selectedCategory != 'All')
                            Text(
                              'We\'re working on adding more ${_selectedCategory.toLowerCase()} tours soon!',
                              style: theme.textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          const SizedBox(height: 16),
                          OutlinedButton(
                            onPressed: _resetFilters,
                            child: const Text('Reset Filters'),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _selectedCategory = 'All';
                                _searchQuery = '';
                              });
                            },
                            child: const Text('Show All Tours'),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
