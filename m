From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.03 manual does not note changes to kernel configuration
Date: Mon, 04 Mar 2019 16:28:50 +0000
Message-ID: <56827.c469317843@nixpkgs.nixlore.dev>
In-Reply-To: <56827@nixpkgs.nixlore.dev>
References: <56827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56827#issuecomment-469317843
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not a definite way yet to configure the `structuredExtraConfig` https://github.com/NixOS/nixpkgs/pull/55755 so I didn't feel like documenting it as:
- it's a new mechanism on top of extraConfig
- I would like to make some progress on https://github.com/NixOS/nixpkgs/issues/55415, which may influence the way we configure the `structuredExtraConfig`.

Meanwhile you can have a look at pkgs/os-specific/linux/kernel/hardened-config.nix or my supermessy repo https://github.com/teto/home/blob/1b60389b9f9e097a2fc213be512da0b528dcde57/nixpkgs/overlays/kernels.nix#L48
