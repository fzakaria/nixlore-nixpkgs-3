From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt 5.12.0 -> 5.12.3 WIP
Date: Sun, 26 May 2019 20:45:11 +0000
Message-ID: <60119.rc287613835@nixpkgs.nixlore.dev>
In-Reply-To: <60119.rc287613512@nixpkgs.nixlore.dev>
References: <60119@nixpkgs.nixlore.dev> <60119.rc287613512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60119#discussion_r287613835
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12717,7 +12717,7 @@ in
>        inherit stdenv fetchurl fetchFromGitHub makeSetupHook;
>        bison = bison2; # error: too few arguments to function 'int yylex(...
>        inherit cups;
> -      harfbuzz = harfbuzzFull;
> +      inherit harfbuzz;

Fixed!
