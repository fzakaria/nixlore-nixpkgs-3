From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 12:45:37 +0000
Message-ID: <48180.rc224432751@nixpkgs.nixlore.dev>
In-Reply-To: <48180.patch.a33dec8cd584@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.patch.a33dec8cd584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224432751
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> +, python3
> +, time
> +, upx
> +, ncurses
> +, libffi
> +, libxml2
> +, zlib
> +, withPEPatterns ? false

Did the arguments here change? I see python -> python3-- if that's all or if they're mostly the same I'd slightly prefer leaving the comments/grouping as it was.
