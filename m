From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm_sensors: 3.5.0 -> 3.6.0
Date: Wed, 23 Oct 2019 20:12:54 +0000
Message-ID: <71668.r306160251@nixpkgs.nixlore.dev>
In-Reply-To: <71668@nixpkgs.nixlore.dev>
References: <71668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71668#pullrequestreview-306160251
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 71668` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- python38Packages.py3status (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)

  21 package were build:
- check-wmiplus (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - collectd (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - collectd-data (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - kdeplasma-addons (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - ksysguard (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - lm_sensors (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - lxqt.lxqt-panel (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - mate.mate-sensors-applet (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - monitoring-plugins (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - netdata (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - plasma-desktop (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - psensor (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - python27Packages.py3status (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - python27Packages.pysensors (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - python37Packages.py3status (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - python37Packages.pysensors (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - python38Packages.pysensors (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - xfce.xfce4-hardware-monitor-plugin (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - xfce.xfce4-sensors-plugin (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - xfce4-14.xfce4-hardware-monitor-plugin (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)
  - xsensors (plasma5.kdeplasma-addons ,plasma5.ksysguard ,plasma5.plasma-desktop ,xfce.xfce4_hardware_monitor_plugin ,xfce.xfce4_sensors_plugin ,xfce4-12.xfce4-hardware-monitor-plugin ,xfce4-12.xfce4-sensors-plugin ,xfce4-12.xfce4_hardware_monitor_plugin ,xfce4-12.xfce4_sensors_plugin)

---
py38.pytest -> py38.py3.status is already failing on Hydra

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
