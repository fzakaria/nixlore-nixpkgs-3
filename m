From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.qgit: 2.8 -> 2.9
Date: Mon, 26 Aug 2019 11:39:44 +0000
Message-ID: <67491.rc317564441@nixpkgs.nixlore.dev>
In-Reply-To: <67491.rc317557356@nixpkgs.nixlore.dev>
References: <67491@nixpkgs.nixlore.dev> <67491.rc317557356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67491#discussion_r317564441
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/qgit/default.nix b/pkgs/applications/version-management/git-and-tools/qgit/default.nix
> @@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;

Thanks! That was quite a while ago. Good to know that this line is not necessary anymore for cmake derivations.
