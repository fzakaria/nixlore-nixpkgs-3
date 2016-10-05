From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add polkit.packages
Date: Wed, 05 Oct 2016 14:07:41 +0000
Message-ID: <19256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19256
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently one must add a package that provides a polkit policy file to `environment.systemPackages`. This also adds any other directory the package has to the system path.

Alternatively we can do something like we do for systemd and dbus:
Add an option `polkit.packages` and add packages that provide policy files there.

I'd like to get thoughts on this before I implement anything.

polkit maintainer, @urkud seems inactive?

not sure whom to cc....

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19256
