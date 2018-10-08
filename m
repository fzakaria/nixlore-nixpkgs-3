From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: init v3.2.0
Date: Mon, 08 Oct 2018 16:37:55 +0000
Message-ID: <48030.rc223428319@nixpkgs.nixlore.dev>
In-Reply-To: <48030.patch.54d305cb7c95@nixpkgs.nixlore.dev>
References: <48030@nixpkgs.nixlore.dev> <48030.patch.54d305cb7c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48030#discussion_r223428319
X-GitHub-Login: c0bw3b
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

I'm not versed in Node packaging but this feels unnecessary.
