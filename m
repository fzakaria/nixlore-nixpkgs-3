From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.23.0
Date: Thu, 07 Mar 2019 16:07:24 +0000
Message-ID: <56587.rc263452050@nixpkgs.nixlore.dev>
In-Reply-To: <56587.patch.4082bafd48c1@nixpkgs.nixlore.dev>
References: <56587@nixpkgs.nixlore.dev> <56587.patch.4082bafd48c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56587#discussion_r263452050
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -61,7 +61,7 @@ let
>  in
>  stdenv.mkDerivation rec {
>  
> -  version = "0.22.0";
> +  version = "0.23.0";

`0.23.1` was [released 3 days ago](https://github.com/bazelbuild/bazel/releases/tag/0.23.1).
