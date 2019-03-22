From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 57a18163783d3d0cb199ad93bcc788c864ec4140
Date: Fri, 22 Mar 2019 05:34:59 +0000
Message-ID: <55187.rc268041967@nixpkgs.nixlore.dev>
In-Reply-To: <55187.rc267943937@nixpkgs.nixlore.dev>
References: <55187@nixpkgs.nixlore.dev> <55187.rc267943937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55187#discussion_r268041967
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazel-remote/default.nix b/pkgs/servers/bazel-remote/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage {

@kalbasit Can that information be included in https://nixos.org/nixpkgs/manual/#sec-language-go?
