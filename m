From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpio: 2.12 -> 2.13
Date: Wed, 06 Nov 2019 17:01:11 +0000
Message-ID: <72908.rc343215000@nixpkgs.nixlore.dev>
In-Reply-To: <72908.patch.7cce1aa0b2b6@nixpkgs.nixlore.dev>
References: <72908@nixpkgs.nixlore.dev> <72908.patch.7cce1aa0b2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72908#discussion_r343215000
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
> @@ -1,30 +1,16 @@
> [...]
> -        + "raw/e9b40d4d4b701f584f826775b75beb10751dc884/"
> -        + "CVE-2015-1197-cpio-2.12.patch";
> -      sha256 = "0ph43m4lavwkc4gnl5h9p3da4kb1pnhwk5l2qsky70dqri8pcr8v";
> -    })
> -
> -    # Report: http://www.openwall.com/lists/oss-security/2016/01/19/4
> -    # Patch from https://lists.gnu.org/archive/html/bug-cpio/2016-01/msg00005.html
> -    ./CVE-2016-2037-out-of-bounds-write.patch

We should also remove this in-tree patch.
