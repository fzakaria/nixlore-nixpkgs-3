From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: 0.7 -> 0.8.0
Date: Sun, 26 Aug 2018 12:49:33 +0000
Message-ID: <45639.rc212825190@nixpkgs.nixlore.dev>
In-Reply-To: <45639.patch.d147053127c4@nixpkgs.nixlore.dev>
References: <45639@nixpkgs.nixlore.dev> <45639.patch.d147053127c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45639#discussion_r212825190
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/dex/default.nix b/pkgs/tools/X11/dex/default.nix
> @@ -1,18 +1,19 @@
> [...]
>      repo = program;
>      rev = "v${version}";
> -    sha256 = "041ms01snalapapaniabr92d8iim1qrxian626nharjmp2rd69v5";
> +    sha256 = "13dkjd1373mbvskrdrp0865llr3zvdr90sc6a6jqswh3crmgmz4k";
>    };
>  
>    propagatedBuildInputs = [ python3 ];
> +  nativeBuildInputs = [ sphinx ];

`python3.pkgs.sphinx`
