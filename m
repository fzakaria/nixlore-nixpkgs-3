From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Thu, 12 Oct 2017 15:49:03 +0000
Message-ID: <30330.rc144331246@nixpkgs.nixlore.dev>
In-Reply-To: <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev> <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#discussion_r144331246
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/home-manager/default.nix b/pkgs/applications/misc/home-manager/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  modulesPathStr = if modulesPath == null then "" else modulesPath;
> +
> +in
> +
> +pkgs.stdenv.mkDerivation rec{
> +  name = "home-manager-${version}";
> +  version="2017-10-11";

Should have spaces around `=`.
