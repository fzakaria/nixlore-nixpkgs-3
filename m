From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: init at 1.2.1
Date: Sat, 13 Jul 2019 08:47:52 +0000
Message-ID: <64694.rc303197392@nixpkgs.nixlore.dev>
In-Reply-To: <64694.rc303197170@nixpkgs.nixlore.dev>
References: <64694@nixpkgs.nixlore.dev> <64694.rc303197170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64694#discussion_r303197392
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  _name = "victor-mono";
> +  version = "1.2.1";
> +in fetchFromGitHub {
> +  name = "${_name}-${version}";
> +  owner = "rubjo";
> +  repo = "victor-mono";
> +  rev = "v${version}";
> +  postFetch = ''

Looks nicer!
