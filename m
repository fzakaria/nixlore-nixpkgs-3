From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Mon, 21 Jan 2019 06:39:14 +0000
Message-ID: <54378.c455963735@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-455963735
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Regarding your kernel config, I think you may need `DRM_AMD_DC_DCN1_01` to get a graphical system based on this: https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/display/Kconfig#L14-L22
