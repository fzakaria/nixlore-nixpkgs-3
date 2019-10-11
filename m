From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 14:41:30 +0000
Message-ID: <69637.rc334026145@nixpkgs.nixlore.dev>
In-Reply-To: <69637.rc334018414@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.rc334018414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334026145
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pagelabels/default.nix b/pkgs/development/python-modules/pagelabels/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pdfrw }:

just curious, do you refer to a specific guideline to suggest the added line, or is that sthg you have seen in a formatter ?
