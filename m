From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: init at 9.5.0, libunarr: init at 1.0.1
Date: Fri, 09 Nov 2018 12:17:52 +0000
Message-ID: <49737.rc232234201@nixpkgs.nixlore.dev>
In-Reply-To: <49737.patch.d52de90dba64@nixpkgs.nixlore.dev>
References: <49737@nixpkgs.nixlore.dev> <49737.patch.d52de90dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49737#discussion_r232234201
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qmake pkgconfig ];
> +  buildInputs = [ poppler libunarr libGLU qtmultimedia qtscript ];
> +  propagatedBuildInputs = [ qtquickcontrols qtgraphicaleffects qtdeclarative ];
> +
> +  meta = {
> +    description = "A comic reader for cross-platform reading and managing your digital comic collection.";

No period at the end of the description
https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
