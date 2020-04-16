From: "mhennings" <mhennings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: Fix broken package.
Date: Thu, 16 Apr 2020 19:15:05 +0000
Message-ID: <84198.rc409790074@nixpkgs.nixlore.dev>
In-Reply-To: <84198.rc408103428@nixpkgs.nixlore.dev>
References: <84198@nixpkgs.nixlore.dev> <84198.rc408103428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84198#discussion_r409790074
X-GitHub-Login: mhennings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -33,4 +34,4 @@ stdenv.mkDerivation {
>      maintainers = with maintainers; [ the-kenny ];
>      platforms = platforms.unix;
>    };
> -}
> +}

ok, done
