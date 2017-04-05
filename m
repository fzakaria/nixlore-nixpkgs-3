From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbanterror: 4.3.1 -> 4.3.2
Date: Wed, 05 Apr 2017 18:43:06 +0000
Message-ID: <24654.rc109996529@nixpkgs.nixlore.dev>
In-Reply-To: <24654.patch.f1480038a467@nixpkgs.nixlore.dev>
References: <24654@nixpkgs.nixlore.dev> <24654.patch.f1480038a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24654#discussion_r109996529
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/urbanterror/default.nix b/pkgs/games/urbanterror/default.nix
> @@ -2,21 +2,21 @@
> [...]
> +         url = "https://github.com/Barbatos/ioq3-for-UrbanTerror-4/archive/release-4.3.2.zip";
> +         sha256 = "0m376hdkk8vjnbdy8zakjazyag6jiw4n8zy4lxhv2ndn9mii8lcx";
>         })
>      ];
>  
>    buildInputs = [ unzip SDL mesa openal curl libXxf86vm ];
> -  sourceRoot = "ioq3-for-UrbanTerror-4-release-4.3.1";
> +  sourceRoot = "ioq3-for-UrbanTerror-4-release-4.3.2";

Would this be better?
```
sourceRoot = "ioq3-for-UrbanTerror-4-release-${version}";
```
