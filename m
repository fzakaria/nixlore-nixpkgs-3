From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libabc: add new libabc package
Date: Thu, 19 Oct 2017 07:06:37 +0000
Message-ID: <30566.rc145613952@nixpkgs.nixlore.dev>
In-Reply-To: <30566.rc145608170@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev> <30566.rc145608170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566#discussion_r145613952
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/abc/libabc.nix b/pkgs/applications/science/logic/abc/libabc.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchhg {
> +    url    = "https://bitbucket.org/alanmi/abc";
> +    rev    = "a2e5bc66a68a72ccd267949e5c9973dd18f8932a";
> +    sha256 = "09yvhj53af91nc54gmy7cbp7yljfcyj68a87494r5xvdfnsj11gy";
> +  };
> +
> +  buildInputs = [ ];

Actually, I was being explicit, but I can remove that and update this pull request shortly.
