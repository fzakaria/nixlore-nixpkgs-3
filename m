From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 20160412 -> 0.4.7.0
Date: Wed, 14 Jun 2017 21:54:42 +0000
Message-ID: <26526.rc122074806@nixpkgs.nixlore.dev>
In-Reply-To: <26526.rc121547476@nixpkgs.nixlore.dev>
References: <26526@nixpkgs.nixlore.dev> <26526.rc121547476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26526#discussion_r122074806
X-GitHub-Login: joachifm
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

Sometimes upstream decides to move tags but that's very bad form; other than that I think referring to a rev by commit id or tag should be equivalent.
