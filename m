From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] indicator libraries: init at 12.10
Date: Mon, 02 Nov 2015 14:30:02 +0000
Message-ID: <10792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10792
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The indicator libraries for GTK2 and GTK3.

The bindings for Mono do not work yet because of some issues with Perl in
gtk-sharp-2 and an Unhandled Exception caused by building with multiple cores:
https://aur.archlinux.org/packages/libindicate-sharp/#comment-290385

Some packages have TODOs for the indicator libraries,
since it is an optional dependency for most packages.
These packages have not been updated by this commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10792
base-commit: c843e08b5ab22bf614d4c63776f8b951e502c196
