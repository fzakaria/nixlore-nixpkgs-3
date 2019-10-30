From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Wed, 30 Oct 2019 15:33:04 +0000
Message-ID: <68097.rc340690828@nixpkgs.nixlore.dev>
In-Reply-To: <68097@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r340690828
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7397,4 +7397,9 @@
>      githubId = 1986844;
>      name = "Daniel Wheeler";
>    };
> +  rakesh4g = {
> +    email = "rakeshgupta4u@gmail.com";
> +    github = "Rakesh4G";
> +    name = "Rakesh Gupta";
> +  };

please add githubId and put this into a different commit

This will also cause a merge conflict with your other PR
