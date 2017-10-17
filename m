From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 17 Oct 2017 09:44:07 +0000
Message-ID: <30484.rc145079115@nixpkgs.nixlore.dev>
In-Reply-To: <30484.rc144978757@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.rc144978757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r145079115
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7796,6 +7800,10 @@ with pkgs;
>  
>    belle-sip = callPackage ../development/libraries/belle-sip { };
>  
> +  libbfd = callPackage ../development/libraries/libbfd { };
> +
> +  binutilsOpcodes = callPackage ../development/libraries/binutils-opcodes { };

Yes, `binutils-opcodes`. We don't do camelCase in package names anymore.
