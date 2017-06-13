From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 20160412 -> 0.4.7.0
Date: Tue, 13 Jun 2017 09:43:23 +0000
Message-ID: <26526.rc121630427@nixpkgs.nixlore.dev>
In-Reply-To: <26526.rc121547476@nixpkgs.nixlore.dev>
References: <26526@nixpkgs.nixlore.dev> <26526.rc121547476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26526#discussion_r121630427
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rigsofrods/default.nix b/pkgs/games/rigsofrods/default.nix
> @@ -4,14 +4,14 @@
> [...]
>    name = "rigsofrods-${version}";
>  
>    src = fetchFromGitHub {
>      owner = "RigsOfRods";
>      repo = "rigs-of-rods";
> -    rev = "1ebd359dbd467b4c3171dd6d054e7d8ec39f78ba";
> -    sha256 = "0h71nrgq5r5cnh20c7wl8jzyaf50dj1b5jdrwihnklpsfyfvjlw4";
> +    rev = "81c2f9392933bbef0ad007c25489d4db7a1cf27d";

I seem to remember some talk of fetchFromGitHub's output varying if a tag name is used instead of a commit hash, that's why I did it this way. I'm not sure though, I might be remembering wrong — I'll change it.
