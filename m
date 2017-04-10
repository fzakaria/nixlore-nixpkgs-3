From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: List of all supported video drivers?
Date: Mon, 10 Apr 2017 16:55:13 +0000
Message-ID: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I get the full list of all supported video drivers for `services.xserver.videoDrivers` option?

1) I'd like for this information to be available in description for mentioned option.
2) Also, analyzing nixos modules, I found video drivers [`"amdgpu"`](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/hardware/video/amdgpu.nix) and [`"amdgpu-pro"`](https://github.com/NixOS/nixpkgs/blob/ce9d30e7349d0f712ed4ce9e6a20102490d364e9/nixos/modules/hardware/video/amdgpu-pro.nix). Is the first one "driver" a valid one? (ping @vcunat)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24801
