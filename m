From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Tue, 23 Jul 2019 07:49:36 +0000
Message-ID: <64891.rc306173001@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc306149889@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc306149889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r306173001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "f1u77y";
> +    repo = pname;
> +    rev = "fcfb1d8f708b8e69bc2ab8b9bc0e2605d9ace585";
> +    sha256 = "0plknl1r3z58sl68s60z4cxlwk7z5ld09lza74x5m8knhr94vwy9";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ glib pcre json-glib gobject-introspection ];

Correct, I thought it is needed because this package connects to D-Bus but never mind. Fixed that and the commit message in the last push.
