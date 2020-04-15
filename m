From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goimapnotify: init at 2.0
Date: Wed, 15 Apr 2020 18:14:46 +0000
Message-ID: <83385.rc409039537@nixpkgs.nixlore.dev>
In-Reply-To: <83385.patch.4792c0b4caa3@nixpkgs.nixlore.dev>
References: <83385@nixpkgs.nixlore.dev> <83385.patch.4792c0b4caa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83385#discussion_r409039537
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7922,6 +7922,12 @@
>      githubId = 895853;
>      name = "Frank Doepper";
>    };
> +  wohanley = {

Usually there's a separate commit with:

```
maintainers: add wohanley
```
