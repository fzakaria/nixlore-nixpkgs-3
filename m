From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to reset all confgi files of a package?
Date: Mon, 12 Jun 2017 14:50:44 +0000
Message-ID: <26533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26533
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

A nix package runs as native on operating system. It is not like docker or chroot. Thats why it uses HOME folder of the current user. And when we close the app, the config files are not deleting.

I try many different versions of the same app on a user. So the app crashes sometimes. Because it reads old/new version's config files.

I know it is not possible to reset the config files of an app. But on linux Hierarchy ( https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard) most of the config files are storing to HOME folder + "/etc" directory. So, Is there any way to start a package by setting "etc" and "Home" directory custom?

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26533
