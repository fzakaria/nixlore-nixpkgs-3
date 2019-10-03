From: "vstinner" <vstinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Thu, 03 Oct 2019 22:34:11 +0000
Message-ID: <70354.rc331281531@nixpkgs.nixlore.dev>
In-Reply-To: <70354.patch.bd7b1aa4e207@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev> <70354.patch.bd7b1aa4e207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#discussion_r331281531
X-GitHub-Login: vstinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hachoir/default.nix b/pkgs/development/python-modules/hachoir/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, urwid
> +, wxPython_4_0
> +, six
> +, flake8

I don't know Nix. Is this a build dependency, or a runtime dependency? flake8 is not needed to run Hachoir.
