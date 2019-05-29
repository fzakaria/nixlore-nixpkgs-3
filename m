From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: init at v5.9.16
Date: Wed, 29 May 2019 20:44:25 +0000
Message-ID: <62215.rc288759864@nixpkgs.nixlore.dev>
In-Reply-To: <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
References: <62215@nixpkgs.nixlore.dev> <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62215#discussion_r288759864
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/igprof/default.nix b/pkgs/development/tools/misc/igprof/default.nix
> @@ -0,0 +1,31 @@
> +{stdenv, fetchFromGitHub, cmake}:
> +
> +stdenv.mkDerivation rec {
> +  version = "5.9.16";
> +  name = "igprof-${version}";

`pname = "igprof";` would be easier.
