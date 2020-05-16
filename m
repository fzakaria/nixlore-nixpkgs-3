From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sat, 16 May 2020 18:38:05 +0000
Message-ID: <87928.rc426179471@nixpkgs.nixlore.dev>
In-Reply-To: <87928.patch.01999161033d@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.patch.01999161033d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r426179471
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5412,6 +5412,12 @@
>      githubId = 5047140;
>      name = "Victor Collod";
>    };
> +  mveytsman = {

You also need to make sure your PR eventually has 2 commits:

```
maintainers: add mveytsman
htmlbeautifier: init at 1.3.1
```
