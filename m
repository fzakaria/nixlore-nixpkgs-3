From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:26:24 +0000
Message-ID: <54425.rc249490677@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.b45ecd0f7072@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.b45ecd0f7072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249490677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosmtpd/default.nix b/pkgs/development/python-modules/aiosmtpd/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchPypi, buildPythonPackage
> +, atpublic }:
> +
> +# python3 only

`disabled = !isPy3k`
