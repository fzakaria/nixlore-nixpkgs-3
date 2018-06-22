From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pykerberos, requests-kerberos, exchangelib
Date: Fri, 22 Jun 2018 08:06:50 +0000
Message-ID: <41892.rc197369491@nixpkgs.nixlore.dev>
In-Reply-To: <41892.patch.b8980e47bdb2@nixpkgs.nixlore.dev>
References: <41892@nixpkgs.nixlore.dev> <41892.patch.b8980e47bdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41892#discussion_r197369491
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exchangelib/default.nix b/pkgs/development/python-modules/exchangelib/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, buildPythonPackage,
> +  lxml, tzlocal, python-dateutil, pygments, future, requests-kerberos,
> +  defusedxml, cached-property, isodate, requests_ntlm, dnspython,
> +  psutil, requests-mock, pyyaml
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "exchangelib";

2 space indentation
