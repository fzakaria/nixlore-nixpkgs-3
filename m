From: "petrodavi" <petrodavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Sun, 15 Mar 2020 17:17:34 +0000
Message-ID: <74998.rc392693705@nixpkgs.nixlore.dev>
In-Reply-To: <74998.rc354140767@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.rc354140767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r392693705
X-GitHub-Login: petrodavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> +{ python3, python3Packages, stdenv }:
> +
> +python3.pkgs.buildPythonPackage rec {

I choose the application, since it looks more what I'm trying to have here.
