From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-ansi: init at 0.2.1
Date: Mon, 09 Sep 2019 13:54:13 +0000
Message-ID: <64310.rc322254726@nixpkgs.nixlore.dev>
In-Reply-To: <64310.rc321879187@nixpkgs.nixlore.dev>
References: <64310@nixpkgs.nixlore.dev> <64310.rc321879187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64310#discussion_r322254726
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix b/pkgs/applications/editors/kakoune/plugins/kak-ansi.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "eraserhd";
> +    repo = "kak-ansi";
> +    rev = "v${version}";
> +    sha256 = "15bw3rhwmary50j850akm766ig6klflgkily60m5zvic0rsvlk2p";
> +  };
> +  buildPhase = ''
> +    $CC -O2 -std=c99 -o kak-ansi-filter kak-ansi-filter.c

ok, done
