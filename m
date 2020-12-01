From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 09:27:01 +0000
Message-ID: <87735.rc533213284@nixpkgs.nixlore.dev>
In-Reply-To: <87735.rc533201805@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.rc533201805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533213284
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3031,6 +3031,8 @@ in
>        protobuf = pkgs.protobuf3_8.overrideDerivation (oldAttrs: { stdenv = clangStdenv; });
>      };
>  
> +    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };

But this is indeed in ibus-engines.
