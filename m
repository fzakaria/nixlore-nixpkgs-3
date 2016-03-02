From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paprefs doesn't start in KDE5 15.09
Date: Wed, 02 Mar 2016 05:01:00 +0000
Message-ID: <13610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13610
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to launch paprefs results in this error, and the program aborts.

```
> paprefs

GConf Error: Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
terminate called after throwing an instance of 'Gnome::Conf::Error'
```

@abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13610
