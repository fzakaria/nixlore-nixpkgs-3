From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Mon, 03 Aug 2020 20:29:27 +0000
Message-ID: <78649.rc464644971@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r464644971
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7522,6 +7522,12 @@
> [...]
>      name = "Albert Safin";
>    };
> +  xfoxawy = {
> +    email = "xfoxawy@gmail.com";
> +    github = "xfoxawy";
> +    githubId = 5111856;
> +    name = "Mohammed Kamal";
> +  }

Please make this into a separate commit:
```
maintainers: add <name>
```
