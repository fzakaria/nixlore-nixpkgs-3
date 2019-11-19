From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `documentation.nixos.includeAllModules = true` breaks local module building
Date: Tue, 19 Nov 2019 07:21:15 +0000
Message-ID: <73743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73743
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using a local module with the said option causes failed `nixos-rebuild`

```
.
.
.
documentation.nixos.includeAllModules = true;
.
.
.
	imports =
	[
		   /home/UJAH/STUFF/nixpkgs/nixos/modules/programs/onedrive.nix
.
.
.

```

**To Reproduce**
Steps to reproduce the behavior:
1. Above two lines! 
2. build!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73743
