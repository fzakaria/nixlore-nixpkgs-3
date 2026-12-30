From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Wed, 30 Dec 2026 00:48:05 +0000
Message-ID: <519313.rc5092921008@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc4952937472@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc4952937472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r5092921008
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/README.md b/pkgs/os-specific/linux/nvidia-x11/README.md

Updated `README.md` to one sentence per line and removed the "holding"/"carrying" phrasing. Let me know if any spots still read oddly.
