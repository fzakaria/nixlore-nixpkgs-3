From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] starship: 0.26.5 -> 0.27.0
Date: Wed, 04 Dec 2019 00:54:38 +0000
Message-ID: <74923.rc353501101@nixpkgs.nixlore.dev>
In-Reply-To: <74923.patch.069058683f8c@nixpkgs.nixlore.dev>
References: <74923@nixpkgs.nixlore.dev> <74923.patch.069058683f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74923#discussion_r353501101
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -1,26 +1,35 @@
> -{ stdenv, fetchFromGitHub, rustPlatform, libiconv, darwin }:
> +{ stdenv, fetchFromGitHub, rustPlatform
> +, libiconv, darwin
> +, substituteAll, coreutils }:

if you apply the other suggestion...
```suggestion
}:
```
