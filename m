From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Upgrade Gitlab Runner
Date: Tue, 28 Mar 2017 19:00:31 +0000
Message-ID: <24254.rc108509203@nixpkgs.nixlore.dev>
In-Reply-To: <24254.rc108507431@nixpkgs.nixlore.dev>
References: <24254@nixpkgs.nixlore.dev> <24254.rc108507431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24254#discussion_r108509203
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1963,6 +1963,7 @@ with pkgs;
>    gitlab = callPackage ../applications/version-management/gitlab { };
>  
>    gitlab-runner = callPackage ../development/tools/continuous-integration/gitlab-runner { };
> +  gitlab-runner1 = callPackage ../development/tools/continuous-integration/gitlab-runner/v1.nix { };

Sure will do
