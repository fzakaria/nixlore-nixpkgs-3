From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-addrlookup: 7 -> 9
Date: Sun, 11 Feb 2018 12:54:42 +0000
Message-ID: <34833.rc167433873@nixpkgs.nixlore.dev>
In-Reply-To: <34833.r95654659@nixpkgs.nixlore.dev>
References: <34833@nixpkgs.nixlore.dev> <34833.r95654659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34833#discussion_r167433873
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/svn-all-fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/svn-all-fast-export/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation {
>      owner = "svn-all-fast-export";
>      repo = "svn2git";
>      rev = version;
> -    sha256 = "0lhnw8f15j4wkpswhrjd7bp9xkhbk32zmszaxayzfhbdl0g7pzwj";

Why is this in here?
