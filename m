From: "DevElCuy" <DevElCuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Security Update] Palemoon 28.2.1
Date: Wed, 28 Nov 2018 03:27:39 +0000
Message-ID: <51160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51160
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On November 13th Palemoon 28.2.0 was released with very important security updates: http://www.palemoon.org/releasenotes.shtml. This browser has an integrated update checker which is complaining repeatedly about the security update (which is good!) 

### Steps to reproduce

Install palemoon, wait a few minutes, a pop-up window raises asking to update palemoon.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-139-generic, Ubuntu, 14.04.5 LTS, Trusty Tahr`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(user): `"nixpkgs-19.03pre160446.206a1c00bae"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51160
