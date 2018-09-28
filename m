From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 13:30:26 +0000
Message-ID: <47442.rc221252638@nixpkgs.nixlore.dev>
In-Reply-To: <47442.rc221234685@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev> <47442.rc221234685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#discussion_r221252638
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1370,6 +1370,8 @@ with pkgs;
>  
>    gmic = callPackage ../tools/graphics/gmic { };
>  
> +  gmic-qt = callPackage ../tools/graphics/gmic-qt { };

yeah. gmic_krita_qt is more accurate
