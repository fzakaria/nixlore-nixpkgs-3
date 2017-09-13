From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: init at 0.6.0
Date: Wed, 13 Sep 2017 13:00:56 +0000
Message-ID: <29310.rc138611233@nixpkgs.nixlore.dev>
In-Reply-To: <29310.r62428023@nixpkgs.nixlore.dev>
References: <29310@nixpkgs.nixlore.dev> <29310.r62428023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29310#discussion_r138611233
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19825,6 +19825,8 @@ in {
>      propagatedBuildInputs = [ self.cffi ];
>    };
>  
> +  s-tui = callPackage ../tools/system/s-tui { };

this is an application and should not be called via `python-packages.nix`.
