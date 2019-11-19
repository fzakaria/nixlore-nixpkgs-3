From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotab: init at 0.0.5
Date: Tue, 19 Nov 2019 21:35:36 +0000
Message-ID: <73777.rc348180737@nixpkgs.nixlore.dev>
In-Reply-To: <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
References: <73777@nixpkgs.nixlore.dev> <73777.patch.d9935b1f717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73777#discussion_r348180737
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brotab/default.nix b/pkgs/tools/misc/brotab/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, glibcLocales, python3 }:

I think python as a variable is easier to conceptualize. Just pass the version in all-packages.nix
```suggestion
{ stdenv, fetchFromGitHub, glibcLocales, python }:
```
