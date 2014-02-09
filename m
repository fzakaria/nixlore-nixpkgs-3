From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networkmanager fails to start on boot
Date: Sun, 09 Feb 2014 21:20:26 +0000
Message-ID: <1720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1720
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Networkmanager fails to start on boot, `systemctl status NetworkManager` show the following errors

```
Feb 09 19:45:47 brauchli NetworkManager[20678]: nm_supplicant_info_set_call: assertion 'call != NULL' failed
Feb 09 19:45:48 brauchli NetworkManager[20678]: nm_supplicant_info_set_call: assertion 'call != NULL' failed
Feb 09 19:45:48 brauchli NetworkManager[20678]: g_dbus_connection_real_closed: Remote peer vanished with error: Underlying GIOStream return...Exiting.
```

Starting it then manually works fine. There are similar (nearly identical) bug reports e.g. on (redhat)[https://bugzilla.redhat.com/show_bug.cgi?id=829258], but they are quite old.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1720
