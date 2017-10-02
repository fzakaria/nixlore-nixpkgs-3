From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: fix spelling in error message
Date: Mon, 02 Oct 2017 00:42:15 +0000
Message-ID: <30007.rc142045879@nixpkgs.nixlore.dev>
In-Reply-To: <30007.rc142045715@nixpkgs.nixlore.dev>
References: <30007@nixpkgs.nixlore.dev> <30007.rc142045715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30007#discussion_r142045879
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -58,7 +58,7 @@ with pkgs;
>    ### Evaluating the entire NixPkgs naively will fail, make failure fast

Sorry, now it should be fixed.
