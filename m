From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable Creative Soundblaster DSP loading
Date: Sun, 29 Mar 2020 19:08:16 +0000
Message-ID: <83658.rc399839565@nixpkgs.nixlore.dev>
In-Reply-To: <83658.rc399839203@nixpkgs.nixlore.dev>
References: <83658@nixpkgs.nixlore.dev> <83658.rc399839203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83658#discussion_r399839565
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -244,6 +244,7 @@ let
>        SND_HDA_RECONFIG    = yes; # Support reconfiguration of jack functions
>        # Support configuring jack functions via fw mechanism at boot
>        SND_HDA_PATCH_LOADER = yes;
> +      SND_HDA_CODEC_CA0132_DSP = yes; # Enable DSP firmware loading on Creative Soundblaster Z/Zx/ZxR/Recon

Looking at Takashis tree this is staged for next, which will mean this will be in 5.8. I'll amend.
