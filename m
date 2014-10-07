From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Activation via systemd failed for unit 'dbus-org.freedesktop.hostname1.service'
Date: Tue, 07 Oct 2014 15:52:39 +0000
Message-ID: <4413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4413
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` journalctl
Oct 07 17:48:51 luz3 dbus[1485]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service'
Oct 07 17:48:51 luz3 dbus[1485]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.hostname1.service': Unit dbus-org.freedesktop.hostname1.service failed to load: No such file or directory.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4413
