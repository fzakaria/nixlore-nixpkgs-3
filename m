From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flootty: init at 3.2.1
Date: Sat, 13 Jan 2018 15:27:16 +0000
Message-ID: <33793.rc161374434@nixpkgs.nixlore.dev>
In-Reply-To: <33793.rc161370999@nixpkgs.nixlore.dev>
References: <33793@nixpkgs.nixlore.dev> <33793.rc161370999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33793#discussion_r161374434
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -225,6 +225,8 @@ in {
>  
>    diff-match-patch = callPackage ../development/python-modules/diff-match-patch { };
>  
> +  flootty = callPackage ../development/python-modules/flootty { };

Should I also move the derivation? If so, what do you think is the right place? development/tools? applications/networking? Somewhere else?
