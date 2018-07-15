From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdown-pp: init at 1.4
Date: Sun, 15 Jul 2018 17:16:08 +0000
Message-ID: <43525.rc202548501@nixpkgs.nixlore.dev>
In-Reply-To: <43525.patch.6d1113d3113e@nixpkgs.nixlore.dev>
References: <43525@nixpkgs.nixlore.dev> <43525.patch.6d1113d3113e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43525#discussion_r202548501
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markdown-pp/default.nix b/pkgs/tools/text/markdown-pp/default.nix
> @@ -0,0 +1,21 @@
> +{ fetchFromGitHub, pythonPackages, stdenv }:
> +
> +with pythonPackages;
> +buildPythonApplication rec {
> +  pname = "MarkdownPP";
> +  version = "1.3";
> +  doCheck = false;

Please provide a reason why you disabled the tests.
