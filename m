From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gstreamer: 1.12.3 -> 1.13.1
Date: Tue, 20 Mar 2018 12:09:26 +0000
Message-ID: <37437.c374574806@nixpkgs.nixlore.dev>
In-Reply-To: <37437@nixpkgs.nixlore.dev>
References: <37437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37437#issuecomment-374574806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37437&attempt_id=2c907c34-3d15-46f8-8a4c-e9ca5f37e3d5)

Attempted: gst_all_1.gstreamer

Partial log (click to expand)
```
make[4]: Leaving directory '/private/tmp/nix-build-gstreamer-1.13.1.drv-0/gstreamer-1.13.1/gst'
make[3]: *** [Makefile:1728: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gstreamer-1.13.1.drv-0/gstreamer-1.13.1/gst'
make[2]: *** [Makefile:932: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gstreamer-1.13.1.drv-0/gstreamer-1.13.1/gst'
make[1]: *** [Makefile:761: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gstreamer-1.13.1.drv-0/gstreamer-1.13.1'
make: *** [Makefile:667: all] Error 2
builder for '/nix/store/hrm27wxav4k05fsyg1dxmlx6pn4ixwxb-gstreamer-1.13.1.drv' failed with exit code 2
error: build of '/nix/store/hrm27wxav4k05fsyg1dxmlx6pn4ixwxb-gstreamer-1.13.1.drv' failed
```
