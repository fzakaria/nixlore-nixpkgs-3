From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpd avahi support & slight refactoring of module
Date: Thu, 16 Feb 2017 00:24:18 +0000
Message-ID: <22855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22855
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add avahiSupport
- mention manpage in module (was not worth an extra PR)

###### Things done

- [x] Tested using sandboxing
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22855
base-commit: 61f2f8c98a505d893c8c999948cb58d207fda1f7
