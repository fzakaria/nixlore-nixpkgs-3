From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openafs: Add support for Linux 5.0 to openafs_1_8
Date: Tue, 05 Mar 2019 15:15:02 +0000
Message-ID: <56859.rc262541778@nixpkgs.nixlore.dev>
In-Reply-To: <56859.patch.ccc58ac58ac2@nixpkgs.nixlore.dev>
References: <56859@nixpkgs.nixlore.dev> <56859.patch.ccc58ac58ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56859#discussion_r262541778
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch b/pkgs/servers/openafs/1.8/patches/do_settimeofday.patch
> @@ -0,0 +1,60 @@
> +commit aa80f892ec39e2984818090a6bb2047430836ee2

This looks exactly like
http://git.openafs.org/?p=openafs.git;a=patch;h=aa80f892ec39e2984818090a6bb2047430836ee2
So we should be able to use fetchpatch after all.
