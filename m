From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Tue, 08 May 2018 15:33:42 +0000
Message-ID: <39514.rc186771287@nixpkgs.nixlore.dev>
In-Reply-To: <39514.patch.3eabf15f9b10@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.patch.3eabf15f9b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r186771287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soxt/default.nix b/pkgs/development/libraries/soxt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  buildInputs = [ coin3d motif xlibsWrapper libGLU_combined ];
> +
> +  meta = {
> +    homepage = http://www.coin3d.org/;
> +    license = stdenv.lib.licenses.bsd3;
> +    description = "High-level, retained-mode toolkit for effective 3D graphics development";

Perhaps "A GUI binding for using Open Inventor with Xt/Motif"
