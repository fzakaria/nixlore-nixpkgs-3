From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Thu, 11 Apr 2019 15:18:36 +0000
Message-ID: <59292.rc274478433@nixpkgs.nixlore.dev>
In-Reply-To: <59292.rc274254966@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.rc274254966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274478433
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev    = "refs/tags/v${version}";
> +    sha256 = "09xy5pmiwq0lxf2m8p4q5r892mfmn32vf8m75p84jnz4707z1l0j";
> +  };
> +
> +  configurePhase = ''
> +    mkdir -p build
> +    cd build
> +    cmake -L ../

Had no idea. It works!
