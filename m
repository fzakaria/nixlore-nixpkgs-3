From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-changelog-generator: init at v1.14.3
Date: Sat, 15 Dec 2018 10:52:40 +0000
Message-ID: <52176.rc241945838@nixpkgs.nixlore.dev>
In-Reply-To: <52176@nixpkgs.nixlore.dev>
References: <52176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52176#discussion_r241945838
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-changelog-generator/shell.nix b/pkgs/development/tools/github-changelog-generator/shell.nix
> @@ -0,0 +1,16 @@
> [...]
> +    libpcap
> +    postgresql
> +    libxml2
> +    libxslt
> +    pkgconfig
> +    bundix
> +  ];
> +}

I don’t understand the purpose of this file — you can update the lock file without actually building and installing the gems with `bundle lock --update`.
