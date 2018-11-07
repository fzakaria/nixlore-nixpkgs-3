From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpcurl: init at 1.0.0
Date: Wed, 07 Nov 2018 12:45:11 +0000
Message-ID: <49837.rc231489763@nixpkgs.nixlore.dev>
In-Reply-To: <49837.rc231403026@nixpkgs.nixlore.dev>
References: <49837@nixpkgs.nixlore.dev> <49837.rc231403026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49837#discussion_r231489763
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpcurl/default.nix b/pkgs/tools/networking/grpcurl/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoPackage rec {
> +  name = "grpcurl-${version}";
> +  version = "1.0.0";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/fullstorydev/grpcurl";
> +
> +  src = fetchgit {

@nlewo done, please take another look
