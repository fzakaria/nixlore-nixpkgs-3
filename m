From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.opencode: init
Date: Thu, 24 Dec 2026 17:08:19 +0000
Message-ID: <602935.rc5048555596@nixpkgs.nixlore.dev>
In-Reply-To: <602935.patch.daaf01c413a2@nixpkgs.nixlore.dev>
References: <602935@nixpkgs.nixlore.dev> <602935.patch.daaf01c413a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602935#discussion_r5048555596
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224170819.AFG0ApCO4JFL5lW769Mz9zDjnJpbgRGDXAeXLf6db5g@z>

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1413,6 +1413,7 @@ in
>      _module.args.opencloudPackage = pkgs.opencloud-production;
>      _module.args.name = "opencloud-production";
>    };
> +  opencode = runTest ./opencode.nix;

[Guidelines](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#new-modules) require new module tests to be added to `passthru.tests`.
