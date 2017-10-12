From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-manager:init at 2017-10-11
Date: Thu, 12 Oct 2017 15:48:40 +0000
Message-ID: <30330.rc144331121@nixpkgs.nixlore.dev>
In-Reply-To: <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev> <30330.patch.74a2c4a141ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330#discussion_r144331121
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/home-manager/default.nix b/pkgs/applications/misc/home-manager/default.nix
> @@ -0,0 +1,51 @@
> +#Taken directly from
> +#https://github.com/rycee/home-manager/blob/9c1b3735b402346533449efc741f191d6ef578dd/home-manager/default.nix
> +
> +{ pkgs

The arguments should be made more "standard". I.e., instead of pulling everything from `pkgs`, should include `stdenv`, `fetchFromGitHub`, `bash`, `coreutils`, etc. here.
