From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Mon, 21 Sep 2020 07:03:14 +0000
Message-ID: <77877.rc491827766@nixpkgs.nixlore.dev>
In-Reply-To: <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r491827766
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2512,6 +2512,8 @@ in
>        protobuf = pkgs.protobuf.overrideDerivation (oldAttrs: { stdenv = clangStdenv; });
>      };
>  
> +    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };

The commit message should match `ibus-engines.rime`.
