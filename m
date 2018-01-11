From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AArch64 for 18.03
Date: Thu, 11 Jan 2018 14:00:48 +0000
Message-ID: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's get AArch64 support into a reasonable state for 18.03. 

- [x] #33749 Make Hydra build the aarch64 sd-image (For Raspberry Pi 3 as the main hardware target) similar to how the ISOs are built: https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L144
- [x] Refactor x86-isms in https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix
- [x] Implement the Packet image: https://github.com/NixOS/nixpkgs/issues/31606. I have some progress in https://github.com/NixOS/nixpkgs/pull/32618.
- [x] ZHF: https://github.com/NixOS/nixpkgs/issues/32326. Let's target to having less failures than Darwin ;)
- [ ] Perhaps migrate some documentation from the Wiki to the official docs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33745
