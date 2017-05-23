From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gitlab runner update
Date: Tue, 23 May 2017 19:13:50 +0000
Message-ID: <26003.rc118081077@nixpkgs.nixlore.dev>
In-Reply-To: <26003.rc117853914@nixpkgs.nixlore.dev>
References: <26003@nixpkgs.nixlore.dev> <26003.rc117853914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26003#discussion_r118081077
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

@elseym Looks reasonable. Are you willing to push this to gitlab runner upstream?
