From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcli: init at 1.8.2
Date: Wed, 01 Jan 2020 23:06:08 +0000
Message-ID: <76791.rc362348267@nixpkgs.nixlore.dev>
In-Reply-To: <76791.patch.1203bd403c6c@nixpkgs.nixlore.dev>
References: <76791@nixpkgs.nixlore.dev> <76791.patch.1203bd403c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76791#discussion_r362348267
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kcli/default.nix b/pkgs/development/tools/kcli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "kcli";
> +    rev = version;
> +    sha256 = "1m9967f9wk1113ap2qmqinqg7gvpmg5y2g1ji0q818qbandzlh23";
> +  };
> +
> +  modSha256 = "1wcqh3306q9wxb6pnl8cpk73vmy36bjv2gil03j7j4pajs1f2lwn";
> +
> +  subPackages = [ "." ];

This can probably be removed unless you're getting errors without it.
