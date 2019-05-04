From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Sat, 04 May 2019 04:01:21 +0000
Message-ID: <59718.rc280968246@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc279715480@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc279715480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r280968246
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16617,9 +16617,11 @@ in
>    bluefish = callPackage ../applications/editors/bluefish {
>      gtk = gtk3;
>    };
> -
> +  
>    bluejeans = callPackage ../applications/networking/browsers/mozilla-plugins/bluejeans { };
>  
> +  bluej-bin = callPackage ../applications/editors/bluej-bin { };

I appreciate the thought behind that.
