From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcMIDI: init at 2017.06.10
Date: Fri, 15 Sep 2017 09:22:02 +0000
Message-ID: <29412.rc139101593@nixpkgs.nixlore.dev>
In-Reply-To: <29412.rc139090310@nixpkgs.nixlore.dev>
References: <29412@nixpkgs.nixlore.dev> <29412.rc139090310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29412#discussion_r139101593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13381,6 +13381,8 @@ with pkgs;
>      libcdio = libcdio082;
>    };
>  
> +  abcmidi = callPackage ../applications/audio/abcmidi { };

You're absolutely correct. Corrected that.
Meanwhile, I don't really get the ordering in `all-packages.nix`.
