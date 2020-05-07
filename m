From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: include header files
Date: Thu, 07 May 2020 15:58:06 +0000
Message-ID: <87141.rc421615729@nixpkgs.nixlore.dev>
In-Reply-To: <87141.patch.436c1540bd97@nixpkgs.nixlore.dev>
References: <87141@nixpkgs.nixlore.dev> <87141.patch.436c1540bd97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87141#discussion_r421615729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wabt/default.nix b/pkgs/development/tools/wabt/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [ ./wasm-rt-impl.patch ];

Does it make sense to send this upstream?
