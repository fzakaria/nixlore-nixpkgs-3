From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Thu, 13 Sep 2018 22:50:12 +0000
Message-ID: <45666.rc217557522@nixpkgs.nixlore.dev>
In-Reply-To: <45666.rc217556635@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev> <45666.rc217556635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#discussion_r217557522
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdftag/default.nix b/pkgs/tools/graphics/pdftag/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "arrufat";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "17zk42h0n33b4p8fqlq2riqwcdi8y9m5n0ccydnk6a4x8rli97b3";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja wrapGAppsHook ];
> +  buildInputs = [ gtk3 poppler vala ];

@jtojnar: Update with that + 1.0.5: https://github.com/NixOS/nixpkgs/pull/46633 as a new pull request as this one is closed.
