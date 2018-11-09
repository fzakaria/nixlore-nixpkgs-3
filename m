From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/system: More Types of CPUs Added
Date: Fri, 09 Nov 2018 14:15:21 +0000
Message-ID: <49588.rc232265888@nixpkgs.nixlore.dev>
In-Reply-To: <49588.patch.e7d2ea13e1b0@nixpkgs.nixlore.dev>
References: <49588@nixpkgs.nixlore.dev> <49588.patch.e7d2ea13e1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49588#discussion_r232265888
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -112,11 +112,26 @@ rec {
>      config = "aarch64-none-elf";
>      libc = "newlib";
>    };
> +  
> +  aarch64be-embedded = {

@Ericson2314 do we have any requirements for systems added in this file?
