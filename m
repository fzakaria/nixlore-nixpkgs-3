From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Mon, 14 Nov 2016 08:11:42 +0000
Message-ID: <20386.rc87753079@nixpkgs.nixlore.dev>
In-Reply-To: <20386.rc87719820@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.rc87719820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r87753079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13837,6 +13853,7 @@ in {
>      };
>    };
>  
> +  magic-wormhole = callPackage ../tools/misc/magic-wormhole {};

None. `youtube-dl` shouldn't be there either, just as ansible and awscli and some others shouldn't be there.
