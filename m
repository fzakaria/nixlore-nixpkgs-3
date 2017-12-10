From: "maiksensi" <maiksensi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move pluggy to separate module
Date: Sun, 10 Dec 2017 13:30:28 +0000
Message-ID: <32392.rc155947674@nixpkgs.nixlore.dev>
In-Reply-To: <32392.rc155819560@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev> <32392.rc155819560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392#discussion_r155947674
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pytest, six, doCheck ? true }:

Okay, good to know. It was a left over from the hypothesis module.
