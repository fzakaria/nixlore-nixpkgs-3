From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 10:57:36 +0000
Message-ID: <45890.rc214510691@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/pkg.nix b/pkgs/development/tools/build-managers/buildbot/pkg.nix
> @@ -1,13 +1,13 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "70f429311c5812ffd334f023f4f50b904be5c672c8674ee6d28a11a7c096f18a";
> +    sha256 = "1hf101pbzp0hppg5znk8bwkipgbl1ayl83w3gdxvwpw54f2l4bql";
>    };
>  
>    propagatedBuildInputs = [ setuptools ];

This can probably be removed.
