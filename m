From: "mmequignon" <mmequignon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: next-browser : UI is blank
Date: Sat, 29 Feb 2020 12:35:17 +0000
Message-ID: <81367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81367
X-GitHub-Login: mmequignon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pages seems to be loaded (I can see queries and traffic), but nothing appears

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.next
2. next https://github.com

**Expected behavior**
I should see something here

**Screenshots**
![image](https://user-images.githubusercontent.com/13200247/75607441-826fac00-5af7-11ea-8df3-a5e37f9efee3.png)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.4, NixOS, 20.09pre213994.e2b4abe3c8f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"home-manager, nixos-20.09pre213994.e2b4abe3c8f"`
 - channels(matthieu): `"home-manager, nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81367
