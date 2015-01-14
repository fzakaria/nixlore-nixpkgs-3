From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue when upgrading and dbus not starting
Date: Wed, 14 Jan 2015 14:17:55 +0000
Message-ID: <5767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5767
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Unit dbus.service cannot be reloaded because it is inactive.
```

I think this has to do with the system activation of systemd services during nixos-rebuild. I think it happens when dbus needs to be first stopped. cc @edolstra perhaps ignoring the error when reloading dbus is fine?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5767
