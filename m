From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mail-parser: init at 3.3.1
Date: Sun, 13 May 2018 08:23:04 +0000
Message-ID: <40353.rc187792670@nixpkgs.nixlore.dev>
In-Reply-To: <40353.patch.fb7340d3e546@nixpkgs.nixlore.dev>
References: <40353@nixpkgs.nixlore.dev> <40353.patch.fb7340d3e546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40353#discussion_r187792670
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, pkgs, buildPythonPackage, glibcLocales, fetchPypi, ipaddress, six, simplejson }:

no `pkgs`
