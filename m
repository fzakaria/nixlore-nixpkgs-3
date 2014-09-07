From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/samba: change options
Date: Sun, 07 Sep 2014 09:55:09 +0000
Message-ID: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove services.samba.defaultShare (which I think is a bad idea/design)
- Add services.samba.configText (to be able to provide complete smb.conf in configuration.nix)

See commits.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3995
base-commit: 9104888b3824932ca6a0b880c9dcf681bac30a55
