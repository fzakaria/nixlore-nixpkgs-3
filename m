From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add types.strMatching
Date: Mon, 04 Dec 2017 23:56:18 +0000
Message-ID: <32256.rc154811529@nixpkgs.nixlore.dev>
In-Reply-To: <32256.patch.17167ae5cffe@nixpkgs.nixlore.dev>
References: <32256@nixpkgs.nixlore.dev> <32256.patch.17167ae5cffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32256#discussion_r154811529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -174,6 +174,13 @@ rec {
>        merge = mergeOneOption;
>      };
>  
> +    strMatching = pattern: mkOptionType {

`matchRegex` or just `match` ?
