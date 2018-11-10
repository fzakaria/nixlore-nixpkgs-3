From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/system: More Types of CPUs Added
Date: Sat, 10 Nov 2018 02:54:16 +0000
Message-ID: <49588.rc232439082@nixpkgs.nixlore.dev>
In-Reply-To: <49588.rc232265888@nixpkgs.nixlore.dev>
References: <49588@nixpkgs.nixlore.dev> <49588.rc232265888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49588#discussion_r232439082
X-GitHub-Login: Ericson2314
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

Not really! The only thing would be trying to keep the `config`s unique.
