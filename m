From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Sun, 07 Feb 2021 23:34:39 +0000
Message-ID: <84068.rc571718873@nixpkgs.nixlore.dev>
In-Reply-To: <84068.rc531473526@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.rc531473526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r571718873
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let 
> +  name = "scala-runners";
> +  owner = "dwijnand";
> +in stdenv.mkDerivation {
> +  inherit name;
> +
> +  meta = with stdenv.lib; {

Done; thanks.
