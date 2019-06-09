From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Sun, 09 Jun 2019 11:32:19 +0000
Message-ID: <62769.rc291834670@nixpkgs.nixlore.dev>
In-Reply-To: <62769.patch.8d0225d0823a@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev> <62769.patch.8d0225d0823a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#discussion_r291834670
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2479,6 +2479,11 @@
>      github = "jonringer";
>      name = "Jonathan Ringer";
>    };
> +  jorise = {

Please include this as a separate commit, before the commit adding the package.
