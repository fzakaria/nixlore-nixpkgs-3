From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heaptrack: 2017-10-30 -> 2018-01-28, enable chart goodness
Date: Thu, 08 Feb 2018 03:07:44 +0000
Message-ID: <34723.c363988436@nixpkgs.nixlore.dev>
In-Reply-To: <34723@nixpkgs.nixlore.dev>
References: <34723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34723#issuecomment-363988436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34723&attempt_id=bc4414ac-1836-4528-8f4d-1d873ef35858)

Partial log (click to expand)
```
shrinking /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28/lib/heaptrack/libexec/heaptrack_interpret
shrinking /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28/lib/heaptrack/libheaptrack_inject.so
shrinking /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28/lib/heaptrack/libheaptrack_preload.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28/lib  /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28/bin 
patching script interpreter paths in /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28
/nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28/bin/heaptrack: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-heaptrack-2018-01-28.drv-0 in /nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28...
postPatchMkspecs
/nix/store/nawv0ms7hvbmsggpjdk5ddi3b9mbkrfb-heaptrack-2018-01-28
```
