From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raylib: Init at 2.6.0
Date: Tue, 31 Mar 2020 16:50:03 +0000
Message-ID: <83861.rc401064003@nixpkgs.nixlore.dev>
In-Reply-To: <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev> <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861#discussion_r401064003
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraylib/default.nix b/pkgs/development/libraries/libraylib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "A simple and easy-to-use library to enjoy videogames programming";
> +    repo = "raylib";
> +    owner = "raysan5";
> +    license = stdenv.lib.licenses.zlib;
> +    maintainers = [ stdenv.lib.mantainers.svantepolk ];
> +    rev = version;
> +    sha256 = hash;

I'm not familiar with some of these [meta-attributes](https://nixos.org/nixpkgs/manual/#chap-meta). Am I missing something?
