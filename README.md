# Safe Volume Override

A boot-time volume policy override module for Shevery.

This module automatically disables Android Safe Volume restrictions and CSD (Cumulative Sound Dose) warnings after boot.

**Requires Shevery:** [HmnDev-Tech/Shevery](https://github.com/HmnDev-Tech/shevery)

**Latest Release:** **Latest Release:** https://github.com/K80KatRose/shevery-module-safe-volume/releases/latest

## Features

- Disables Safe Volume enforcement
- Disables CSD warning enforcement
- Automatically reapplies settings after reboot
- Lightweight boot-time implementation

## Requirements

- Shevery
- ADB Modules support
- A compatible Android device

## Installation

1. Download the latest release ZIP from the Releases page.
2. Open Shevery.
3. Navigate to **ADB Modules**.
4. Install the release ZIP.
5. Enable the module.
6. Reboot the device.

## Notes

- Android behavior may vary between versions and manufacturers.
- This module is intended for users who understand the risks associated with prolonged high-volume audio exposure.
- This module changes software-enforced volume policies only. It does not modify hardware audio capabilities.

## Support

Issues, bug reports, and compatibility feedback are welcome.

## Author

K80

## License

MIT
