From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Tue, 09 Jul 2019 19:58:49 +0000
Message-ID: <64310.rc301767412@nixpkgs.nixlore.dev>
In-Reply-To: <64310.r259726808@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.r259726808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r301767412
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins.nix b/pkgs/applications/editors/kakoune/plugins.nix
> @@ -1,5 +1,42 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "eraserhd";
> +      repo = "kak-ansi";
> +      rev = "v${version}";
> +      sha256 = "15bw3rhwmary50j850akm766ig6klflgkily60m5zvic0rsvlk2p";
> +    };
> +
> +    buildInputs = [ stdenv ];

This shouldn’t be necessary.
