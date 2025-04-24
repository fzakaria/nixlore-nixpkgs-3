From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootfs tarball
Date: Thu, 24 Apr 2025 04:43:56 +0000
Message-ID: <19522.c2826370331@nixpkgs.nixlore.dev>
In-Reply-To: <19522@nixpkgs.nixlore.dev>
References: <19522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19522#issuecomment-2826370331
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also interested in this. I would like to create a root filesystem tarball of a NixOS system flake that can be extracted on a android device and booted via a custom, fastboot-compatible boot.img file.
Edit: this might work for my use case? https://github.com/NixOS/nixpkgs/blob/46b1bc1d5ea0a35b6b91f9a974e22585025cf67c/nixos/modules/profiles/docker-container.nix#L21
