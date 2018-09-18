From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput - two-finger scrolling frequently scrolls the wrong way
Date: Tue, 18 Sep 2018 13:11:20 +0000
Message-ID: <46832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the unstable channel, libinput recently (around 2018-09-01) went from version 1.11.0 to version 1.11.3.  Around the same time, on my MacBook Pro 2012, two-finger scrolling became unreliable.  Sometimes swiping two fingers down on the trackpad moves the page on the screen up, and sometimes it moves it down.

### Steps to reproduce

Install NixOS unstable channel on a MacBook Pro and test scrolling in multiple programs.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`
 - channels(jason): `"nixpkgs-18.03.133192.45f52f765cd"`
 - nixpkgs: `/home/jason/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46832
