From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Thu, 18 Jul 2019 08:48:23 +0000
Message-ID: <64565.rc304803648@nixpkgs.nixlore.dev>
In-Reply-To: <64565.rc304711950@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.rc304711950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r304803648
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kjv";
> +  version = "20190311";
> +
> +  src = fetchFromGitHub {
> +    owner = "LukeSmithxyz";

It seems fine and simpler to me to package the fork, and I'd prefer to stick with that.  Just let me know if you don't consider that to be acceptable.
