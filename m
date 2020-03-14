From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staccato: remove broken and unmaintained package
Date: Sat, 14 Mar 2020 16:22:22 +0000
Message-ID: <82114.rc392600182@nixpkgs.nixlore.dev>
In-Reply-To: <82114.patch.ca015df0c3a5@nixpkgs.nixlore.dev>
References: <82114@nixpkgs.nixlore.dev> <82114.patch.ca015df0c3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82114#discussion_r392600182
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/staccato/default.nix b/pkgs/tools/text/staccato/default.nix
> @@ -1,33 +0,0 @@
> [...]
> -
> -  # Delete this on next update; see #79975 for details
> -  legacyCargoFetcher = true;
> -
> -  cargoSha256 = "0h1822hba6lpv14y6hgn8qgh7p812b3kkf592ggr6yjlhqfh37n7";
> -
> -  meta = {
> -    broken = true;

Note that this was marked as broken in 2017 in 5f8cf0048ea0
