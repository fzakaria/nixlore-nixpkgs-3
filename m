From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-slack: Init at 2019-08-18
Date: Sun, 15 Sep 2019 17:20:06 +0000
Message-ID: <68850.rc324472732@nixpkgs.nixlore.dev>
In-Reply-To: <68850.rc324469197@nixpkgs.nixlore.dev>
References: <68850@nixpkgs.nixlore.dev> <68850.rc324469197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68850#discussion_r324472732
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dylex";
> +    repo = "slack-libpurple";
> +    rev = "be97802c7fd0b611722d2f551756e2a2672f6084";
> +    sha256 = "0l6hwnnv6zzszxkk0a3nli88w5gijvlc9qgkkai0sb4v4c504y5v";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

Resolved in latest commit.
