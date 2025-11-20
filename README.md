# Habit tracker

A beautiful and functional habit tracking application built with Flutter. Track your daily habits, monitor your progress, and build consistency with an intuitive and modern user interface.

## Features

### ✨ Core Functionality
- **Create & Manage Habits**: Add, edit, and delete habits with custom names, descriptions, colors, and icons
- **Daily Tracking**: Mark habits as completed for any day with a simple tap
- **Visual Progress**: See your weekly progress at a glance with a 7-day view
- **Streak Tracking**: Monitor your consecutive days of completion
- **Completion Rates**: Track weekly and monthly completion percentages

### 📊 Statistics & Analytics
- **Overall Statistics**: View total habits, completions, average completion rate, and longest streak
- **Weekly Chart**: Bar chart showing daily completions for the current week
- **Monthly Chart**: Line chart displaying completion trends throughout the month
- **Habit Details**: Individual statistics for each habit including streaks and completion rates

### 🎨 User Experience
- **Modern UI/UX**: Clean, intuitive interface with Material Design 3
- **Customizable Habits**: Choose from 8 colors and 12 icons to personalize your habits
- **Target Days**: Set weekly targets (1-7 days) for each habit
- **Smooth Animations**: Polished interactions and transitions
- **Dark Mode Ready**: Theme structure supports easy dark mode implementation

### 💾 Data Persistence
- **Local Storage**: All data is saved locally using SharedPreferences
- **No Internet Required**: Fully functional offline
- **Automatic Sync**: Changes are saved automatically

## Screenshots

The app features:
- **Home Screen**: List of all habits with quick completion toggle
- **Add/Edit Screen**: Create or modify habits with full customization
- **Statistics Screen**: Comprehensive analytics and visualizations

## Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd habit_tracker
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Building for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── habit.dart           # Habit data model
├── providers/
│   └── habit_provider.dart  # State management with Provider
├── screens/
│   ├── home_screen.dart     # Main screen with habit list
│   ├── add_edit_habit_screen.dart  # Create/edit habit screen
│   └── stats_screen.dart    # Statistics and analytics screen
├── services/
│   └── habit_service.dart   # Data persistence service
├── theme/
│   └── app_theme.dart       # App theme and styling
└── widgets/
    └── habit_card.dart      # Reusable habit card widget
```

## Dependencies

- **flutter**: SDK
- **provider**: State management
- **shared_preferences**: Local data storage
- **intl**: Date formatting and internationalization
- **fl_chart**: Beautiful charts and graphs
- **uuid**: Unique ID generation

## Documentation

- **[User Guide](USER_GUIDE.md)**: Comprehensive guide on how to use the app, including step-by-step instructions, tips for success, and troubleshooting
- **README**: Technical documentation and development information (this file)

## Usage Guide

### Creating a Habit

1. Tap the **"+ New Habit"** button on the home screen
2. Enter a habit name (required)
3. Optionally add a description
4. Choose a color from 8 available options
5. Select an icon from 12 available icons
6. Set your target days per week (1-7)
7. Tap **"Create Habit"**

### Tracking Habits

- **Mark as Complete**: Tap the circle icon on any habit card to mark it complete for today
- **View Weekly Progress**: See a 7-day view showing completion status for each day
- **Edit Habit**: Tap on any habit card to edit its details
- **Delete Habit**: Open the edit screen and tap the delete icon

### Viewing Statistics

1. Tap the **analytics icon** in the app bar
2. View overall statistics including:
   - Total habits and completions
   - Average completion rate
   - Longest streak
3. Explore weekly and monthly charts
4. Review individual habit details

## Features in Detail

### Habit Model
- Unique ID for each habit
- Name and description
- Custom color and icon
- Completion tracking by date
- Target days per week
- Automatic calculation of streaks and completion rates

### State Management
- Uses Provider pattern for efficient state management
- Automatic UI updates when data changes
- Optimized rebuilds for better performance

### Data Persistence
- All habits are saved to local storage
- Data persists across app restarts
- JSON serialization for efficient storage

## Customization

### Adding New Colors
Edit `lib/theme/app_theme.dart` and add colors to the `habitColors` list.

### Adding New Icons
Edit `lib/theme/app_theme.dart` and add icon names to the `habitIcons` list. Make sure to update the `_getIconData` method in widgets that use icons.

### Theme Customization
Modify `AppTheme.lightTheme` in `lib/theme/app_theme.dart` to customize colors, fonts, and other theme properties.

## Future Enhancements

Potential features for future versions:
- [ ] Dark mode support
- [ ] Habit reminders and notifications
- [ ] Export data to CSV/JSON
- [ ] Cloud sync across devices
- [ ] Habit templates
- [ ] Social sharing of achievements
- [ ] Widget support for home screen
- [ ] Multiple habit categories
- [ ] Habit streaks calendar view
- [ ] Achievement badges

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the MIT License.

## Support

For issues, questions, or suggestions, please open an issue on the repository.

## Acknowledgments

- Built with [Flutter](https://flutter.dev/)
- UI inspired by Material Design 3
- Charts powered by [fl_chart](https://pub.dev/packages/fl_chart)

---

**Happy Habit Tracking! 🎯**
