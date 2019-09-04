From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: improve content
Date: Wed, 04 Sep 2019 04:53:49 +0000
Message-ID: <67962.rc320571578@nixpkgs.nixlore.dev>
In-Reply-To: <67962.patch.2833665f072f@nixpkgs.nixlore.dev>
References: <67962@nixpkgs.nixlore.dev> <67962.patch.2833665f072f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67962#discussion_r320571578
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -1,48 +1,114 @@
> [...]
> +Most contributions are based on and merged into these branches:
> +
> +* `master` is the main branch where all small contributions go
> +* `staging` is branched from master, and mass-rebuilds (changes
> +  affecting over 100 packages) and other large contributions go to this
> +  branch
> +* `staging-next` is branched from staging and only fixes to stabilize
> +  and security fixes should be contributed to this branch. This branch

and mass rebuilding security fixes.
