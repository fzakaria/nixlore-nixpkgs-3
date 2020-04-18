From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: per RFC45, remove more unquoted URLs
Date: Sat, 18 Apr 2020 12:41:54 +0000
Message-ID: <85493.rc410693052@nixpkgs.nixlore.dev>
In-Reply-To: <85493.patch.fadcfc3ea425@nixpkgs.nixlore.dev>
References: <85493@nixpkgs.nixlore.dev> <85493.patch.fadcfc3ea425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85493#discussion_r410693052
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
> @@ -55,12 +55,12 @@ in
> [...]
> -        url = https://github.com/haskell-suite/haskell-src-exts/commit/258e072fe9e37f94360b7488b58ea2832843bbb8.patch;
> +        url = "https://github.com/haskell-suite/haskell-src-exts/commit/258e072fe9e37f94360b7488b58ea2832843bbb8.patch";
>          sha256 = "0ja6ai41v9plinlhjwja282m6ahn6mw4xi79np0jxqk83cg0z1ff";
>      })
>      # Adapt to MonadFail proposal (enables building on GHC >= 8.8)
>      (pkgs.fetchpatch {
> -        url = https://gist.githubusercontent.com/mikesperber/0f2addaf3fbe97ffb4a5234d8711ba41/raw/e09e20998283c7195e82d546ba9266d290eb000d/gistfile1.txt;
> +        url = "https://gist.githubusercontent.com/mikesperber/0f2addaf3fbe97ffb4a5234d8711ba41/raw/e09e20998283c7195e82d546ba9266d290eb000d/gistfile1.txt";

Oops, sorry, I let these through just recently.

cc @mikesperber as well
