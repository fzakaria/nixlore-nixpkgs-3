From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 12:53:46 +0000
Message-ID: <48180.rc224435290@nixpkgs.nixlore.dev>
In-Reply-To: <48180.patch.a33dec8cd584@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.patch.a33dec8cd584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224435290
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> -  buildInputs = [ ncurses libffi libxml2 zlib ];
> +  buildInputs = [
> +    openssl
> +    ncurses
> +    libffi
> +    libxml2
> +    zlib
> +  ];

Well I haven't done a great job maintaining this (thank you for the update!!) so I think stylistically whatever works best for you sounds good to me.  Don't have strong preference on style change here other than avoiding changing style unnecessarily.  But since you're changing most of the file anyway this works for me :).

(same goes for my earlier comment about the arguments)
