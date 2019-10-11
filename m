From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch to another configuration crashes X server
Date: Fri, 11 Oct 2019 06:25:22 +0000
Message-ID: <70954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70954
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have some child configuration specified in `nesting.clone`. In the recent `nixos-unstable` channel, switching to a child using something like `/run/current-system/fine-tune/child-1/bin/switch-to-configuration test` will crash the xserver. Switching works fine in the `nixos-19.09` channel.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to recent `nixos-unstable` channel and build.
2. Switch to another configuration using `switch-to-configuration`

**Additional context**
I'm using gnome3 desktop with gdm.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.5, NixOS, 20.03pre196201.07d4df59626 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(mlatus): `"home-manager, nixpkgs-20.03pre196201.07d4df59626, rolling-20.03pre196523.9cf81e9174e"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70954
