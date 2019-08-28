From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Wed, 28 Aug 2019 12:57:41 +0000
Message-ID: <59914.c525733184@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-525733184
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can check in a nix-shell how the configuration is generated, warnings appear at the end when nix was not able to select a requested config item `eval "$configurePhase"`

I suppose I forgot to mention I'm using NixOps.  Is there an easy way to initiate a nix-shell for NixOps deployments? Or would it be easiest to debug in a different manner?
