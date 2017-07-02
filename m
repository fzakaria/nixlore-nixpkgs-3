From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwallet does not start
Date: Sun, 02 Jul 2017 09:09:12 +0000
Message-ID: <27038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27038
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since a couple of days kwallet does not start anymore.
```
$ journalctl -r | grep kwallet | head
Jul 02 11:00:46 fr-laptop xsession[1404]: plasma-nm: Error opening kwallet.
Jul 02 11:00:46 fr-laptop xsession[1404]: Invalid DBus reply:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
Jul 02 11:00:46 fr-laptop xsession[1404]: The kwalletd service is still not registered
Jul 02 11:00:46 fr-laptop xsession[1404]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
Jul 02 11:00:46 fr-laptop xsession[1404]: The kwalletd service is still not registered
Jul 02 11:00:46 fr-laptop xsession[1404]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
Jul 02 11:00:46 fr-laptop xsession[1404]: The kwalletd service is still not registered
Jul 02 11:00:46 fr-laptop xsession[1404]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
Jul 02 11:00:46 fr-laptop xsession[1404]: The kwalletd service is still not registered
Jul 02 11:00:46 fr-laptop xsession[1404]: Couldn't start kwalletd:  QDBusError("org.freedesktop.DBus.Error.Spawn.ExecFailed", "Failed to execute program org.kde.kwalletd5: No such file or directory")
```

## Technical details

Nixpkgs at 1add3519dffca4fa40e539904c3c9522582167f7 but I recall the issue existed already before then.


cc maintainer @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27038
