From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions.python-language-server: init
Date: Mon, 30 Sep 2019 14:14:00 +0000
Message-ID: <70058.rc329600117@nixpkgs.nixlore.dev>
In-Reply-To: <70058.patch.33d36a5bcbb9@nixpkgs.nixlore.dev>
References: <70058@nixpkgs.nixlore.dev> <70058.patch.33d36a5bcbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70058#discussion_r329600117
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/language-server.nix b/pkgs/misc/vscode-extensions/python/language-server.nix
> @@ -0,0 +1,19 @@
> +{ fetchurl, extractNuGet, arch }:
> +let
> +
> +  languageServerSha256 = {
> +    linux-x64 = "1w3y0sn6ijk1vspi4lailg1q1iy9lwslhx92c7jbrrkiaszvaqwn";
> +    osx-x64 = "069qwwl08fa24rsnln4i5x9mfriqaw920l6v2j8d1r0zylxnyjsa";

the mac sha should be wrong, let's hope CI can give the correct one,
