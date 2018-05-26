From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.7 -> 2.9.0
Date: Sat, 26 May 2018 20:56:17 +0000
Message-ID: <41113.c392287641@nixpkgs.nixlore.dev>
In-Reply-To: <41113@nixpkgs.nixlore.dev>
References: <41113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41113#issuecomment-392287641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41113&attempt_id=632bfd45-2a8f-4a35-85a2-8535ef52b34e)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/bin/cbc-pillowfight
shrinking /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/bin/cbc
shrinking /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/lib/libcouchbase_libevent.so
shrinking /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/lib/libcouchbase.so.2.0.56
gzipping man pages under /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/lib  /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0/bin
patching script interpreter paths in /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0
checking for references to /build in /nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0...
/nix/store/9afmkq9vkfz2vvkn9aygrgdnrjkzl94s-libcouchbase-2.9.0
```
