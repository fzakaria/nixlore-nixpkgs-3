From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup: 2.4.9 -> 2.4.12
Date: Sun, 15 Jul 2018 11:27:49 +0000
Message-ID: <43413.rc202540292@nixpkgs.nixlore.dev>
In-Reply-To: <43413.rc202523530@nixpkgs.nixlore.dev>
References: <43413@nixpkgs.nixlore.dev> <43413.rc202523530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43413#discussion_r202540292
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4364,6 +4364,7 @@ with pkgs;
>    pepper = callPackage ../tools/admin/salt/pepper { };
>  
>    percona-xtrabackup = callPackage ../tools/backup/percona-xtrabackup {
> +    stdenv = overrideCC stdenv gcc5;

No problem, I'll help you with that. Will push a fix here shortly.
