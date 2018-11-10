From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 20:57:14 +0000
Message-ID: <44076.rc232465687@nixpkgs.nixlore.dev>
In-Reply-To: <44076.rc232455048@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.rc232455048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232465687
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/package.json b/pkgs/development/interpreters/clojurescript/lumo/package.json
> @@ -0,0 +1,110 @@
> +{
> +  "name": "lumo-cljs",

Can you look over my PR now, this looks quite strange, the version name actually takes relative path, and that's appended to the nodePackages attribute name. But it works fine like this (hopefully GrahamcOfBorg aggrees).
