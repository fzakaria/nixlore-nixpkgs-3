From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webassemblyjs tool suite: init at 1.7.8
Date: Mon, 15 Oct 2018 14:56:35 +0000
Message-ID: <45225.rc225197836@nixpkgs.nixlore.dev>
In-Reply-To: <45225.rc225004168@nixpkgs.nixlore.dev>
References: <45225@nixpkgs.nixlore.dev> <45225.rc225004168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45225#discussion_r225197836
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
> @@ -1872,7 +1872,7 @@ let
>        packageName = "strip-ansi";
>        version = "3.0.1";
>        src = fetchurl {
> -        url = "https://registry.npmjs.org/strip-ansi/-/strip-ansi-3.0.1.tgz";
> +        url = "http://registry.npmjs.org/strip-ansi/-/strip-ansi-3.0.1.tgz";

Not coming back :'( It did get two updates though, so I did a push -f
