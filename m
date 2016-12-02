From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: 2.2 -> 2.5
Date: Fri, 02 Dec 2016 06:58:08 +0000
Message-ID: <20848.rc90594585@nixpkgs.nixlore.dev>
In-Reply-To: <20848.patch.813e5284cf46@nixpkgs.nixlore.dev>
References: <20848@nixpkgs.nixlore.dev> <20848.patch.813e5284cf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20848#discussion_r90594585
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -1,32 +1,27 @@
> [...]
>      keyring
>      minidb
>      pyyaml
>      requests2
>    ];
>  
> -  postFixup = ''
> -    wrapProgram "$out/bin/urlwatch" --prefix "PYTHONPATH" : "$PYTHONPATH"

that should indeed be removed
