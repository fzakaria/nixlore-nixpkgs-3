From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kgpg segfaults when clicking on "Configure KGpg..." in the menu
Date: Fri, 09 Jan 2015 14:21:35 +0000
Message-ID: <5664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5664
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

I had this issue with a fresh nixos installation. I reported the [issue upstream](https://bugs.kde.org/show_bug.cgi?id=342634), it was marked as duplicate of a already solved issue. My solution was to add the unstable channel and install kgpg from there, which solved the whole issue.

I'd like to back-port the `nixos-unstable` version of `kgpg` to the `nixos-14.12` branch, but I don't know how, as I'm a newbie here. If you guys would guide me, I'd love to do it, though!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5664
