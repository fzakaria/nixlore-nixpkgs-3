From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Upgrade Gitlab Runner
Date: Tue, 28 Mar 2017 18:53:47 +0000
Message-ID: <24254.rc108507431@nixpkgs.nixlore.dev>
In-Reply-To: <24254.patch.837312420274@nixpkgs.nixlore.dev>
References: <24254@nixpkgs.nixlore.dev> <24254.patch.837312420274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24254#discussion_r108507431
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1963,6 +1963,7 @@ with pkgs;
>    gitlab = callPackage ../applications/version-management/gitlab { };
>  
>    gitlab-runner = callPackage ../development/tools/continuous-integration/gitlab-runner { };
> +  gitlab-runner1 = callPackage ../development/tools/continuous-integration/gitlab-runner/v1.nix { };

Can you rename this to `gitlab-runner_1_11`?
