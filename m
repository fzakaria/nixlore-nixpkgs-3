From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-9p: init
Date: Sat, 21 Dec 2019 00:27:28 +0000
Message-ID: <76117.rc360614748@nixpkgs.nixlore.dev>
In-Reply-To: <76117@nixpkgs.nixlore.dev>
References: <76117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76117#discussion_r360614748
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rust-9p/default.nix b/pkgs/servers/rust-9p/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  stdenv, fetchFromGitHub, rust
> +}:

Should be one line: https://nixos.org/nixpkgs/manual/#sec-syntax
