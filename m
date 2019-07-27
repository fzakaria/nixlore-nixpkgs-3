From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sat, 27 Jul 2019 19:07:31 +0000
Message-ID: <65438.rc307974746@nixpkgs.nixlore.dev>
In-Reply-To: <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.patch.d3f6aef265a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r307974746
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "2.4";
> +
> +  src = fetchFromGitHub {
> +        owner = "tome2";
> +        repo = "tome2";
> +        rev = "4e6a906c80ff07b75a6acf4ff585b47303805e46";
> +        sha256 = "06bddj55y673d7bnzblk8n01z32l6k2rad3bpzr8dmw464hx4wwf";
> +      };

2 space indent to match the rest of the file and the coding standards, and put the closing `};` at the same indentation level as `src`.
