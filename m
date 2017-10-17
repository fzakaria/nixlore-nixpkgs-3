From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 17 Oct 2017 15:46:01 +0000
Message-ID: <30484.rc145172244@nixpkgs.nixlore.dev>
In-Reply-To: <30484.rc144978757@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev> <30484.rc144978757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r145172244
X-GitHub-Login: Ericson2314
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

> We don't do camelCase in package names anymore.

Oh, glad I asked! I saw a vague trend but had no idea that was the policy. Kebob FTW!
