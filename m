From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Fri, 04 Oct 2019 11:40:05 +0000
Message-ID: <70354.rc331459667@nixpkgs.nixlore.dev>
In-Reply-To: <70354.rc331281744@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev> <70354.rc331281744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#discussion_r331459667
X-GitHub-Login: dadada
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

Is there a way to install hachoir without hachoir-wx and hachoir-urwid? There seems to be a way to [enable optional dependencies](https://github.com/NixOS/nixpkgs/pull/70354/commits/8316b9ba37013e2e8ebe0405e8993e83b7f9d252) using build flags. Separate derivations for hachoir-wx and hachoir-urwid would be another option.
