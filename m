From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gitlab runner update
Date: Mon, 22 May 2017 21:53:29 +0000
Message-ID: <26003.rc117854457@nixpkgs.nixlore.dev>
In-Reply-To: <26003.rc117853914@nixpkgs.nixlore.dev>
References: <26003@nixpkgs.nixlore.dev> <26003.rc117853914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26003#discussion_r117854457
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -32,6 +32,8 @@ buildGoPackage rec {
>      sha256 = "0n8hcj2b1pb95x4bd7fb9ri43vgc4h2dj2v3iiziw2imqjyphfx4";
>    };
>  
> +  patches = [ ./v1-fix-shell-path.patch ];

Yes there has been no change to that file ;) Thanks for the patch anyway 👍
