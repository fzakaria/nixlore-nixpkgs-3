From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Wed, 08 Feb 2017 21:04:58 +0000
Message-ID: <22297.rc100169575@nixpkgs.nixlore.dev>
In-Reply-To: <22297.patch.6fc34fd48a01@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev> <22297.patch.6fc34fd48a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#discussion_r100169575
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +     incremental
> +   ];
> +
> +   meta = with stdenv.lib; {
> +     homepage = http://github.com/twisted/treq;
> +     description = "A requests-like API built on top of twisted.web's Agent";
> +     license = licenses.mit;
> +     maintainers = maintainers.nando0p;

Isn't this expected to be a list?
