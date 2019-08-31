From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sat, 31 Aug 2019 12:09:46 +0000
Message-ID: <65438.rc319721998@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r319721998
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "tome2";
> +    rev = "4e6a906c80ff07b75a6acf4ff585b47303805e46";
> +    sha256 = "06bddj55y673d7bnzblk8n01z32l6k2rad3bpzr8dmw464hx4wwf";
> +  };
> +
> +  buildInputs = [ ncurses libX11 ];
> +
> +  nativeBuildInputs = [ cmake boost ];

`boost` belongs in `buildInputs`.
