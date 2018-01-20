From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuclad: init at 0.2.4
Date: Sat, 20 Jan 2018 11:10:15 +0000
Message-ID: <34067.rc162780157@nixpkgs.nixlore.dev>
In-Reply-To: <34067.patch.8e478f8fe194@nixpkgs.nixlore.dev>
References: <34067@nixpkgs.nixlore.dev> <34067.patch.8e478f8fe194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34067#discussion_r162780157
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gnuclad/default.nix b/pkgs/applications/graphics/gnuclad/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.2.4";
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/gnuclad/trunk/0.2/+download/${name}-${version}.tar.gz";
> +    sha256 = "0ka2kscpjff7gflsargv3r9fdaxhkf3nym9mfaln3pnq6q7fwdki";
> +  };
> +
> +  buildInputs = [

Remove it since it is empty.
