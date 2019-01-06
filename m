From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 3.2.1
Date: Sun, 06 Jan 2019 12:38:28 +0000
Message-ID: <48726.rc245507120@nixpkgs.nixlore.dev>
In-Reply-To: <48726.patch.ca9fc7cb541a@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev> <48726.patch.ca9fc7cb541a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726#discussion_r245507120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/siphashc/default.nix b/pkgs/development/python-modules/siphashc/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv
> +, fetchPypi
> +, buildPythonPackage
> +, python

unused
