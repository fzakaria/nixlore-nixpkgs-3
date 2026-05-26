From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Tue, 26 May 2026 17:10:08 +0000
Message-ID: <519313.rc3305546649@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.b21d4278ed61@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.b21d4278ed61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3305546649
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260526171008.N501FJaJSvbDC_8Q5DtS5bX0jbP430XCn3-0UK9XX1c@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix

This doesn't work, these sources produce a different hash due to the `.github` directory added on github
