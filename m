From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sun, 11 Nov 2018 23:04:39 +0000
Message-ID: <44076.rc232508976@nixpkgs.nixlore.dev>
In-Reply-To: <44076.rc232503789@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev> <44076.rc232503789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232508976
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/deps.nix b/pkgs/development/interpreters/clojurescript/lumo/deps.nix
> @@ -0,0 +1,392 @@
> [...]
> +        "https://repo.clojars.org/"
> +        "https://repo1.maven.org/"
> +        "http://central.maven.org/maven2/"
> +        "http://oss.sonatype.org/content/repositories/releases/"
> +        "http://oss.sonatype.org/content/repositories/public/"
> +        "http://repo.typesafe.com/typesafe/releases/"
> +      ];
> +  pkgs = import <nixpkgs> {};

You could just add `pkgs: ` at the top of this file, remove line 10 instead.
