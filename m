From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Fri, 12 Jun 2020 12:44:27 +0000
Message-ID: <82442.rc439395728@nixpkgs.nixlore.dev>
In-Reply-To: <82442.patch.6239e44edf83@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.patch.6239e44edf83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r439395728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/redkite/default.nix b/pkgs/development/libraries/redkite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1qg52m6pqilyq601qlwyp7dj921gis2j3vg7x5dpwrkb85iml71n";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ cairo ];
> +
> +  enableParallelBuilding = true;

`enableParallelBuilding` is enabled by default in meson and cmake packages.
