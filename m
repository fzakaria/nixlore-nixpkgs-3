From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Wed, 25 Jan 2017 20:03:32 +0000
Message-ID: <21822.rc97866524@nixpkgs.nixlore.dev>
In-Reply-To: <21822.rc97845642@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.rc97845642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r97866524
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/freerdp/unstable.nix b/pkgs/applications/networking/remote/freerdp/unstable.nix
> @@ -6,6 +6,7 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> +  version = ";";

(accidentally did `git commit -am` on an unstaged local change ... reverting this line)
