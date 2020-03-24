From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Tue, 24 Mar 2020 19:19:47 +0000
Message-ID: <82346.rc397402862@nixpkgs.nixlore.dev>
In-Reply-To: <82346.patch.4bd096a61953@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.patch.4bd096a61953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r397402862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3349,6 +3349,12 @@
> [...]
>      name = "Jens Binkert";
>    };
> +  jerengie = {
> +    email = "me@jerengie.de";
> +    github = "jerengie";
> +    githubID = 1221065;
> +    name = "Jens-Rene Giesen";
> +  };

this should be a separate commit as well:
```
maintainers: add jerengie
```
