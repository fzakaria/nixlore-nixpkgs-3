From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webassemblyjs tool suite: init at 1.7.8
Date: Sun, 14 Oct 2018 18:52:30 +0000
Message-ID: <45225.rc225004168@nixpkgs.nixlore.dev>
In-Reply-To: <45225.patch.ff937fd06c5f@nixpkgs.nixlore.dev>
References: <45225@nixpkgs.nixlore.dev> <45225.patch.ff937fd06c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45225#discussion_r225004168
X-GitHub-Login: infinisil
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

Oh actually, this is weird, why did it switch to http? Can you maybe run ./generate.sh again with the latest master version?
