From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbus: Build on Darwin (Regression fix)
Date: Mon, 04 May 2015 14:59:51 +0000
Message-ID: <7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7694
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-enables building dbus on darwin, disabled in 232b71c6e8d0722270568567c9a343ad7e15602d.

Dbus does build on Darwin, and is a dependency of several important packages
such as gtk3.

@wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7694
base-commit: 63efc2ee3877f9da46455445ef6827d192fcdfe7
