From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 57a18163783d3d0cb199ad93bcc788c864ec4140
Date: Fri, 22 Mar 2019 06:14:07 +0000
Message-ID: <55187.rc268046678@nixpkgs.nixlore.dev>
In-Reply-To: <55187.rc267943937@nixpkgs.nixlore.dev>
References: <55187@nixpkgs.nixlore.dev> <55187.rc267943937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55187#discussion_r268046678
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazel-remote/default.nix b/pkgs/servers/bazel-remote/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage {

@uri-canva it's already there, it's just not on the manual online as it's still version 18.09. I published the manual [here](https://kalbas.it/nixpkgs/pull/57080/doc/#sec-language-go), it's also described on the announcement on my [blog](https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/).
