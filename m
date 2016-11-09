From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: init at 2016.11.16
Date: Wed, 09 Nov 2016 15:52:19 +0000
Message-ID: <20263.rc87218819@nixpkgs.nixlore.dev>
In-Reply-To: <20263.patch.a0b7ce3ac6cf@nixpkgs.nixlore.dev>
References: <20263@nixpkgs.nixlore.dev> <20263.patch.a0b7ce3ac6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20263#discussion_r87218819
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -489,6 +489,8 @@ in
>  
>    autorevision = callPackage ../tools/misc/autorevision { };
>  
> +  bloaty = callPackage ../tools/misc/bloaty { };

Better move to `development/tools`
