From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Tue, 28 May 2019 15:32:47 +0000
Message-ID: <61116.rc288167789@nixpkgs.nixlore.dev>
In-Reply-To: <61116.patch.c9d1a0d2520c@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev> <61116.patch.c9d1a0d2520c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#discussion_r288167789
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
> @@ -0,0 +1,30 @@
> +{callPackage, stdenv, fetchFromGitHub, ...}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gitstatus";
> +  version = "20190506";

According to the manual:
```suggestion
  version = "unstable-2019-05-06";
```
