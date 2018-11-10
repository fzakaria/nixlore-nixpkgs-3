From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 15:31:04 +0000
Message-ID: <44076.rc232455441@nixpkgs.nixlore.dev>
In-Reply-To: <44076.rc232455048@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.rc232455048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232455441
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
> @@ -0,0 +1,110 @@
> +{
> +  "name": "lumo-cljs",

Another thing, if two nix epression want to fetch the same url with the same sha sum, isn't that resource shared in nix-store, even tough the reference is seperate?
