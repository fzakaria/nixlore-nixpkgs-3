From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Sat, 29 Jun 2024 21:19:30 +0000
Message-ID: <59914.c2198339373@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-2198339373
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into a similar issue where I had to use the kernelPatches extraConfig workaround.

the configuration script kept reading `DRM_PANEL_BOE_TH101MB31UIG002_28A` before its dependency `BACKLIGHT_CLASS_DEVICE` and would fail.
