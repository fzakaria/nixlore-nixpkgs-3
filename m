From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ibus-engines.rime
Date: Tue, 01 Dec 2020 09:19:08 +0000
Message-ID: <87735.rc533201805@nixpkgs.nixlore.dev>
In-Reply-To: <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
References: <87735@nixpkgs.nixlore.dev> <87735.patch.a23830fb970f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87735#discussion_r533201805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3031,6 +3031,8 @@ in
>        protobuf = pkgs.protobuf3_8.overrideDerivation (oldAttrs: { stdenv = clangStdenv; });
>      };
>  
> +    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };

I think this should be in ibus-engines a few lines above but I am not 100% sure.
