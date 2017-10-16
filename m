From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Mon, 16 Oct 2017 21:56:38 +0000
Message-ID: <30484.rc144979773@nixpkgs.nixlore.dev>
In-Reply-To: <30484.rc144978757@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.rc144978757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r144979773
X-GitHub-Login: abbradar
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

I vote `binutils-opcodes`!
