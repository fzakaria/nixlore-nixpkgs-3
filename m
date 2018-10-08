From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 17:29:41 +0000
Message-ID: <48059.c427916899@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427916899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=fd777405-8582-42bb-9a8f-4d1b029cc768)

Attempted: arrow-cpp

Partial log (click to expand)
```
  See also

    /build/apache-arrow-0.11.0/cpp/build/glog_ep-prefix/src/glog_ep-stamp/glog_ep-download-*.log


make[2]: *** [CMakeFiles/glog_ep.dir/build.make:90: glog_ep-prefix/src/glog_ep-stamp/glog_ep-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:137: CMakeFiles/glog_ep.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/6gv7v99840pc4gqszjvwcbnhb7qhrgv6-arrow-cpp-0.11.0.drv' failed with exit code 2
error: build of '/nix/store/6gv7v99840pc4gqszjvwcbnhb7qhrgv6-arrow-cpp-0.11.0.drv' failed
```
