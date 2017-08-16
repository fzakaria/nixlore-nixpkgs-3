From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poretools: init at 0.6.0
Date: Wed, 16 Aug 2017 18:47:28 +0000
Message-ID: <28320.rc133534631@nixpkgs.nixlore.dev>
In-Reply-To: <28320.rc133534025@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev> <28320.rc133534025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320#discussion_r133534631
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/poretools/default.nix b/pkgs/applications/science/biology/poretools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://github.com/arq5x/${pname}";
> +    rev = "e426b1f09e86ac259a00c261c79df91510777407";
> +    sha256 = "0bglj833wxpp3cq430p1d3xp085ls221js2y90w7ir2x5ay8l7am";
> +  };
> +
> +  buildInputs = [hdf5];

Oh, could be, I'll test it without and get back to you.
