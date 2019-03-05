From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openafs: Add support for Linux 5.0 to openafs_1_8
Date: Tue, 05 Mar 2019 17:11:18 +0000
Message-ID: <56859.rc262594993@nixpkgs.nixlore.dev>
In-Reply-To: <56859.rc262541778@nixpkgs.nixlore.dev>
References: <56859@nixpkgs.nixlore.dev> <56859.rc262541778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56859#discussion_r262594993
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch b/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
> @@ -0,0 +1,60 @@
> +commit aa80f892ec39e2984818090a6bb2047430836ee2

Yes, fetchpatch will apply some extra filtering to the patches, so the hash from the fixed-output derivation will often not match the original patches hash.
