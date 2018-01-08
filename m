From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Mon, 08 Jan 2018 16:10:30 +0000
Message-ID: <32760.rc160183358@nixpkgs.nixlore.dev>
In-Reply-To: <32760.rc157376791@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.rc157376791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160183358
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -0,0 +1,26 @@
> +{ python3Packages, fetchPypi , python , stdenv }:

I assume I have to call with `pythonPackages` then?
