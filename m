From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luakit: New expression
Date: Sat, 08 Feb 2014 13:49:07 +0000
Message-ID: <1708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1708
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a small issue regarding `libunique` left: Sometimes (not always), you get the message:

```
(.luakit-wrapped:17645): Unique-DBus-WARNING **: Unable to open a connection to the session bus: /nix/store/riscsd14aj678l1q5dv9jhhd88lc6sg1-dbus-libs-1.6.16/bin/dbus-launch terminated abnormally without any error message

(.luakit-wrapped:17645): Unique-DBus-WARNING **: Unable to connect to the running instance, aborting.
```

Then, luakit starts a new instance, even though another one is already running. Not sure how to fix this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1708
base-commit: 8d877463f697cdd965343fcf3636d64f1efce633
