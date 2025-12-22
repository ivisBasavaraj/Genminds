import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/notification.dart';
import '../../mock_data/mock_data.dart';

class NotificationsNotifier extends StateNotifier<List<AppNotification>> {
  NotificationsNotifier() : super(MockData.notifications);

  void markAsRead(String notificationId) {
    state = state.map((notification) {
      if (notification.id == notificationId) {
        return AppNotification(
          id: notification.id,
          title: notification.title,
          description: notification.description,
          visitor: notification.visitor,
          host: notification.host,
          timestamp: notification.timestamp,
          type: notification.type,
          severity: notification.severity,
          isRead: true,
        );
      }
      return notification;
    }).toList();
  }

  void markAllAsRead() {
    state = state.map((notification) {
      return AppNotification(
        id: notification.id,
        title: notification.title,
        description: notification.description,
        visitor: notification.visitor,
        host: notification.host,
        timestamp: notification.timestamp,
        type: notification.type,
        severity: notification.severity,
        isRead: true,
      );
    }).toList();
  }

  void addNotification(AppNotification notification) {
    state = [notification, ...state];
  }

  void removeNotification(String notificationId) {
    state = state.where((notification) => notification.id != notificationId).toList();
  }
}

final notificationsProvider = StateNotifierProvider<NotificationsNotifier, List<AppNotification>>((ref) {
  return NotificationsNotifier();
});