From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sat, 14 Oct 2017 05:26:14 +0000
Message-ID: <30399.rc144686807@nixpkgs.nixlore.dev>
In-Reply-To: <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev> <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#discussion_r144686807
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
> @@ -0,0 +1,128 @@
> [...]
> +  # ├── 16_09.json
> +  # ├── 17_03.json
> +  # └── 17_09.json
> +  #
> +  # ... then this file would produce this attribute set:
> +  #
> +  # $ nix-instantiate --eval --expr 'import ./default.nix'
> +  # { 16_09 = `; 17_03 = `; 17_09 = `; }

Maybe it should be mentioned that ``` is a Nix path value.
