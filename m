From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] pythonPackages.cq-editor: init at 0.1RC1
Date: Mon, 29 Jul 2019 06:29:06 +0000
Message-ID: <65378.rc308071420@nixpkgs.nixlore.dev>
In-Reply-To: <65378.patch.f13408ab3e84@nixpkgs.nixlore.dev>
References: <65378@nixpkgs.nixlore.dev> <65378.patch.f13408ab3e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65378#discussion_r308071420
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery/default.nix b/pkgs/development/python-modules/cadquery/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pyparsing
> +, opencascade_oce
> +, pythonocc-core

@costrouc, you've probably already noticed this, but CadQuery use [their own branch of pythonocc-core](https://github.com/CadQuery/pythonocc-core) and the current one from nixpkgs won't work.

edit: Wait, you said you had CadQuery working? It's possible I've made a mistake somewhere while testing your changes, and the nixpkgs version actually works. I'm a beginner at all this. Let me know if you are interested in where my attempts are going wrong.
