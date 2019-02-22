From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Fri, 22 Feb 2019 17:53:12 +0000
Message-ID: <56197.rc259448242@nixpkgs.nixlore.dev>
In-Reply-To: <56197.rc259448076@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev> <56197.rc259448076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#discussion_r259448242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -151,4 +148,7 @@ in {
>      };
>    };
>  
> +  unbound = super.unbound.override {
> +    static = true;

Oh, there does not seem to be a standard on naming things like this.
