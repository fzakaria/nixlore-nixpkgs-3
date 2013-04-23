From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Submit/php fpm
Date: Tue, 23 Apr 2013 21:19:55 +0000
Message-ID: <487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Belongs to: https://github.com/NixOS/nixos/pull/153

 purpose:
      PHP: fpm support (including patches for systemd socket activation)
      nixos systemd unit implementation
      keep old PHP-5.2 working even though its horrible outdated.

```
keep everything in one file, because most code is the same, eg the code to build
extensions (apc, xdebug, ..)
```

This includes the multiple-versions-in-one-file patch which can be dropped if somebody tests apc and verifies that the new version (which hasn't been updated either) works.

See https://github.com/NixOS/nixpkgs/pull/310

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487
base-commit: 0cf499828f047a386d6a315222b7e5d479f59494
