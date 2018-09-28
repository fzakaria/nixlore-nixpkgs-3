From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 11:47:20 +0000
Message-ID: <47442.rc221226688@nixpkgs.nixlore.dev>
In-Reply-To: <47442.rc221159677@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev> <47442.rc221159677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#discussion_r221226688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    rev = "b9a6876684f40852ca39300c9d7e7d676cb81b14";
> +    sha256 = "0f69r460lyfb021m7bs8s4rxa3png51cbp1izywsy3sprjd1s57p";
> +  };
> +
> +  gmic_qt = fetchFromGitHub {
> +    owner = "c-koi";
> +    repo = "gmic-qt";
> +    rev = "9e992cff2db418032b849458f5c9443267c7162c";

Ok then please use tags to fetch the source.
