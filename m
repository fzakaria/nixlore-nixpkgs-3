From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Sun, 02 Feb 2020 23:17:54 +0000
Message-ID: <78649.rc373884054@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r373884054
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7522,6 +7522,11 @@
>      githubId = 5121426;
>      name = "Albert Safin";
>    };
> +  xfoxawy = {
> +    email = "xfoxawy@gmail.com";
> +    github = "xfoxawy";
> +    name = "Mohammed Kamal";
> +  }

You're missing the `githubId`. Yours is `5111856` which I got from https://api.github.com/users/xfoxawy as mentioned at the top of `maintainers/maintainer-list.nix`.
