import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum ServiceStatus { todayBooking, completed, pending }

class CustomerServiceRecord {
  const CustomerServiceRecord({
    required this.customerName,
    required this.phone,
    required this.vehicle,
    required this.plateNumber,
    required this.serviceType,
    required this.scheduleLabel,
    required this.status,
  });

  final String customerName;
  final String phone;
  final String vehicle;
  final String plateNumber;
  final String serviceType;
  final String scheduleLabel;
  final ServiceStatus status;
}

/// Customer management screen organized into three tabs:
/// Today's Bookings, Completed Services, and Pending Services.
class CustomerManagementScreen extends StatefulWidget {
  const CustomerManagementScreen({
    super.key,
    this.records = _sampleRecords,
  });

  final List<CustomerServiceRecord> records;

  static const List<CustomerServiceRecord> _sampleRecords = [
    CustomerServiceRecord(
      customerName: 'Arjun Nair',
      phone: '9876543210',
      vehicle: 'Hyundai Creta',
      plateNumber: 'TN 37 AB 1204',
      serviceType: 'Full Periodic Service',
      scheduleLabel: 'Today, 10:30 AM',
      status: ServiceStatus.todayBooking,
    ),
    CustomerServiceRecord(
      customerName: 'Priya Sharma',
      phone: '9845011223',
      vehicle: 'Honda City',
      plateNumber: 'TN 38 CD 4589',
      serviceType: 'Oil & Filter Change',
      scheduleLabel: 'Today, 12:00 PM',
      status: ServiceStatus.todayBooking,
    ),
    CustomerServiceRecord(
      customerName: 'Karthik Raj',
      phone: '9790012345',
      vehicle: 'Maruti Swift',
      plateNumber: 'TN 66 EF 7821',
      serviceType: 'Brake Pad Replacement',
      scheduleLabel: 'Today, 09:00 AM',
      status: ServiceStatus.completed,
    ),
    CustomerServiceRecord(
      customerName: 'Meena Devi',
      phone: '9944022334',
      vehicle: 'Toyota Innova',
      plateNumber: 'TN 37 GH 9012',
      serviceType: 'Wheel Alignment & Balancing',
      scheduleLabel: 'Yesterday, 04:15 PM',
      status: ServiceStatus.completed,
    ),
    CustomerServiceRecord(
      customerName: 'Suresh Babu',
      phone: '9600033445',
      vehicle: 'Tata Nexon EV',
      plateNumber: 'TN 38 JK 3310',
      serviceType: 'Battery & Diagnostics Check',
      scheduleLabel: 'Due Today, 03:30 PM',
      status: ServiceStatus.pending,
    ),
    CustomerServiceRecord(
      customerName: 'Divya Krishnan',
      phone: '9551144556',
      vehicle: 'Kia Seltos',
      plateNumber: 'TN 66 LM 5567',
      serviceType: 'AC Cooling Inspection',
      scheduleLabel: 'Due Tomorrow, 11:00 AM',
      status: ServiceStatus.pending,
    ),
  ];

  @override
  State<CustomerManagementScreen> createState() =>
      _CustomerManagementScreenState();
}

class _CustomerManagementScreenState extends State<CustomerManagementScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CustomerServiceRecord> _filter(ServiceStatus status) {
    final normalized = _query.trim().toLowerCase();
    return widget.records.where((item) {
      if (item.status != status) return false;
      if (normalized.isEmpty) return true;
      return item.customerName.toLowerCase().contains(normalized) ||
          item.vehicle.toLowerCase().contains(normalized) ||
          item.plateNumber.toLowerCase().contains(normalized) ||
          item.serviceType.toLowerCase().contains(normalized);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final todayList = _filter(ServiceStatus.todayBooking);
    final completedList = _filter(ServiceStatus.completed);
    final pendingList = _filter(ServiceStatus.pending);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Customers'),
          bottom: TabBar(
            tabs: [
              Tab(text: "Today's (${todayList.length})"),
              Tab(text: 'Completed (${completedList.length})'),
              Tab(text: 'Pending (${pendingList.length})'),
            ],
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search customer, vehicle, or plate...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _CustomerListView(
                      records: todayList,
                      emptyMessage: "No bookings scheduled for today.",
                    ),
                    _CustomerListView(
                      records: completedList,
                      emptyMessage: 'No completed services found.',
                    ),
                    _CustomerListView(
                      records: pendingList,
                      emptyMessage: 'No pending services found.',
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
}

class _CustomerListView extends StatelessWidget {
  const _CustomerListView({
    required this.records,
    required this.emptyMessage,
  });

  final List<CustomerServiceRecord> records;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return Center(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Text(
            emptyMessage,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: AppSpacing.screenPadding,
      itemCount: records.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) => _CustomerCard(record: records[index]),
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({required this.record});

  final CustomerServiceRecord record;

  (String label, Color color) _statusMeta() {
    switch (record.status) {
      case ServiceStatus.todayBooking:
        return ("Today's Booking", AppColors.warning);
      case ServiceStatus.completed:
        return ('Completed', AppColors.success);
      case ServiceStatus.pending:
        return ('Pending', AppColors.accent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (badgeLabel, badgeColor) = _statusMeta();

    return Card(
      child: Padding(
        padding: AppSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: badgeColor.withValues(alpha: 0.14),
                  foregroundColor: badgeColor,
                  child: Text(
                    record.customerName[0].toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(record.customerName, style: textTheme.titleMedium),
                      Text(record.phone, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.12),
                    borderRadius:
                        const BorderRadius.all(Radius.circular(AppRadii.sm)),
                  ),
                  child: Text(
                    badgeLabel,
                    style: textTheme.labelSmall?.copyWith(color: badgeColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Icon(Icons.directions_car_outlined, size: 16),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    '${record.vehicle} • ${record.plateNumber}',
                    style: textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                const Icon(Icons.build_outlined, size: 16),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(record.serviceType, style: textTheme.bodyMedium),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                const Icon(Icons.schedule_outlined, size: 16),
                const SizedBox(width: AppSpacing.xs),
                Text(record.scheduleLabel, style: textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
