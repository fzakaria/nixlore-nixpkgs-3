From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: init at 1.0.4
Date: Fri, 19 Oct 2018 06:59:11 +0000
Message-ID: <48614.rc226549123@nixpkgs.nixlore.dev>
In-Reply-To: <48614.patch.10e029829c66@nixpkgs.nixlore.dev>
References: <48614@nixpkgs.nixlore.dev> <48614.patch.10e029829c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48614#discussion_r226549123
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-prompt/default.nix b/pkgs/development/tools/kube-prompt/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:

`stdenv` is not used.
