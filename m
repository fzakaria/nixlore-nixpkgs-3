From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] msbuild: init at 15.8
Date: Mon, 26 Nov 2018 18:30:25 +0000
Message-ID: <50842.rc236374361@nixpkgs.nixlore.dev>
In-Reply-To: <50842.rc235544178@nixpkgs.nixlore.dev>
References: <50842@nixpkgs.nixlore.dev> <50842.rc235544178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50842#discussion_r236374361
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic-cmake.nix b/pkgs/development/compilers/mono/generic-cmake.nix
> @@ -76,6 +76,10 @@ stdenv.mkDerivation rec {
>    # [1] https://github.com/mono/mono/blob/master/scripts/gmcs.in
>    + ''
>      ln -s $out/bin/mcs $out/bin/gmcs
> +  ''

I don't have a good build machine. Could you see if it still runs without it?
