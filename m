From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using overlays to change nixos module behaviour
Date: Mon, 10 Sep 2018 06:25:33 +0000
Message-ID: <46464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46464
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello,

I have been reading about overlays, and I wonder if it is possible to use them to override behaviour of one or more nixos modules. The only examples I have seen with overlays concerned packages (and not nixos modules).

Say for example, I wanted to implement [this PR](https://github.com/NixOS/nixpkgs/pull/35841) as an overlay because It is specific to my setup, could it be done with overlays ?

In more details, how could I change `nixos/modules/tasks/network-interfaces-systemd.nix` code (without having to rebase patches on top of nixpks) ? Could overlays do that ?

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46464
