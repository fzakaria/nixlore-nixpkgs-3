From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd: init at 2019-07-26
Date: Sun, 28 Jul 2019 00:35:39 +0000
Message-ID: <65436.rc307981517@nixpkgs.nixlore.dev>
In-Reply-To: <65436.rc307981349@nixpkgs.nixlore.dev>
References: <65436@nixpkgs.nixlore.dev> <65436.rc307981349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65436#discussion_r307981517
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "linkerd";
> +  version = "065dd3ec9d4b84c90383b31be16ccadd34a8ab0d";

Thanks! Fixed!
