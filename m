From: "lem0n4de" <lem0n4de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android studio freezes after fresh install
Date: Sat, 01 Jun 2019 12:55:33 +0000
Message-ID: <62389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62389
X-GitHub-Login: lem0n4de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Freshly installed android studio fails to open. It starts with a window that asks import a config or not, then shows the splash screen, then a grey window which does anything. I have been waiting for 30 minutes at least for it to go away but it is stuck.

### Steps to reproduce
1. Add `android-studio` to `environment.systemPackages`
2. Run `nixos-rebuild switch`
3. Run `android-studio`
4. Pass the import question and see frozen screen.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.03.172764.50d5d73e22b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(lem0n): `"home-manager"`
 - channels(root): `"nixos-19.03.172764.50d5d73e22b, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62389
