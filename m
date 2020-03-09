From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: remove old version 2.6.3
Date: Mon, 09 Mar 2020 01:22:40 +0000
Message-ID: <82096.rc389428847@nixpkgs.nixlore.dev>
In-Reply-To: <82096.patch.1fac50dbc816@nixpkgs.nixlore.dev>
References: <82096@nixpkgs.nixlore.dev> <82096.patch.1fac50dbc816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82096#discussion_r389428847
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/2.6.3.nix b/pkgs/applications/office/ledger/2.6.3.nix
> @@ -1,41 +0,0 @@
> [...]
> -      Ledger is a powerful, double-entry accounting system that is accessed
> -      from the UNIX command-line. This may put off some users, as there is
> -      no flashy UI, but for those who want unparalleled reporting access to
> -      their data, there really is no alternative.
> -    '';
> -
> -    platforms = stdenv.lib.platforms.all;
> -    broken = true; # https://hydra.nixos.org/build/59124559/nixlog/1

Note that it's been marked as broken since 2017!
