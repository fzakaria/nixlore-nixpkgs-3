From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 12:23:36 +0000
Message-ID: <47442.rc221234685@nixpkgs.nixlore.dev>
In-Reply-To: <47442.patch.b7f2c92d0669@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev> <47442.patch.b7f2c92d0669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#discussion_r221234685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1370,6 +1370,8 @@ with pkgs;
>  
>    gmic = callPackage ../tools/graphics/gmic { };
>  
> +  gmic-qt = callPackage ../tools/graphics/gmic-qt { };

`gmic_krita_qt` or `gmic_qt`?
