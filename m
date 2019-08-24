From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: 0.3.3 -> 0.4.3
Date: Sat, 24 Aug 2019 22:50:40 +0000
Message-ID: <67408.rc317376735@nixpkgs.nixlore.dev>
In-Reply-To: <67408.patch.62b75df413f5@nixpkgs.nixlore.dev>
References: <67408@nixpkgs.nixlore.dev> <67408.patch.62b75df413f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67408#discussion_r317376735
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -1,21 +1,20 @@
> [...]
> +  version = "0.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "evcxr";
> -    rev = "ae07ccf08723b7aec0de57d540822b89088ca036";
> -    sha256 = "1apc93z9vvf6qks5x2pad45rnrj9kjl812rj78w5zmmizccp2fhf";
> +    rev = "58ef3c7914ab0d958144fe8615a10c9653b217d0";

Author just tagged all their releases https://github.com/google/evcxr/releases/tag/v0.4.3 :sparkles:
