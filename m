From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passh: init at 2020-03-18
Date: Thu, 19 Mar 2020 03:46:36 +0000
Message-ID: <82289.rc394775699@nixpkgs.nixlore.dev>
In-Reply-To: <82289.rc394775313@nixpkgs.nixlore.dev>
References: <82289@nixpkgs.nixlore.dev> <82289.rc394775313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82289#discussion_r394775699
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/passh/default.nix b/pkgs/tools/networking/passh/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchFromGitHub, stdenv }:

I consider stdenv.lib to be an antipattern as lib and stdenv have nothing to do with each other.
