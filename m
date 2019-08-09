From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] maintainers: add github user IDs in service to NixOS/rfcs#39
Date: Fri, 09 Aug 2019 10:39:48 +0000
Message-ID: <66361.rc312423753@nixpkgs.nixlore.dev>
In-Reply-To: <66361.patch.c60e4b45ffdf@nixpkgs.nixlore.dev>
References: <66361@nixpkgs.nixlore.dev> <66361.patch.c60e4b45ffdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66361#discussion_r312423753
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7,6 +7,7 @@
>  
>        # Optional
>        github = "GithubUsername";
> +      github_id = your-github-id;

Should be `githubId`.
