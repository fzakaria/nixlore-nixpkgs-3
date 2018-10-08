From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 17:30:22 +0000
Message-ID: <48059.c427917138@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427917138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=6c245600-358c-4d39-8b8f-8aef9c73933b)

Attempted: arrow-cpp

Partial log (click to expand)
```
  See also

    /build/apache-arrow-0.11.0/cpp/build/glog_ep-prefix/src/glog_ep-stamp/glog_ep-download-*.log


make[2]: *** [CMakeFiles/glog_ep.dir/build.make:90: glog_ep-prefix/src/glog_ep-stamp/glog_ep-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:137: CMakeFiles/glog_ep.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/gmngf61nzrckmidkk2z21jk204bhg2vy-arrow-cpp-0.11.0.drv' failed with exit code 2
error: build of '/nix/store/gmngf61nzrckmidkk2z21jk204bhg2vy-arrow-cpp-0.11.0.drv' failed
```
