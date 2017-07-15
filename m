From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Sat, 15 Jul 2017 10:28:47 +0000
Message-ID: <27379.rc127581498@nixpkgs.nixlore.dev>
In-Reply-To: <27379.rc127579463@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev> <27379.rc127579463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#discussion_r127581498
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -0,0 +1,35 @@
> +{
> +stdenv, buildPythonPackage, fetchPypi,
> +pip, pandoc, glibcLocales,
> +haskellPackages, texlive

@wizzup for `haskellPackages` and `texlive` your approach is ok.
