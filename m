From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: 0.6.1 -> 0.6.2
Date: Tue, 27 Feb 2018 08:49:35 +0000
Message-ID: <35771.c368790520@nixpkgs.nixlore.dev>
In-Reply-To: <35771@nixpkgs.nixlore.dev>
References: <35771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35771#issuecomment-368790520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35771&attempt_id=cf680994-6667-4041-ac6f-ab2746a42b41)

Partial log (click to expand)
```
shrinking /nix/store/cw60fklhl2vfvf68l6jv16cwyczai8ns-gst-plugins-bad-1.12.3/lib/libgstbadvideo-1.0.so.0.1203.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cw60fklhl2vfvf68l6jv16cwyczai8ns-gst-plugins-bad-1.12.3/lib 
patching script interpreter paths in /nix/store/cw60fklhl2vfvf68l6jv16cwyczai8ns-gst-plugins-bad-1.12.3
checking for references to /tmp/nix-build-gst-plugins-bad-1.12.3.drv-0 in /nix/store/cw60fklhl2vfvf68l6jv16cwyczai8ns-gst-plugins-bad-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/gdrs3364ck7ngi8444nh2flli7g1dqz3-gst-plugins-bad-1.12.3-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdrs3364ck7ngi8444nh2flli7g1dqz3-gst-plugins-bad-1.12.3-dev/lib 
patching script interpreter paths in /nix/store/gdrs3364ck7ngi8444nh2flli7g1dqz3-gst-plugins-bad-1.12.3-dev
checking for references to /tmp/nix-build-gst-plugins-bad-1.12.3.drv-0 in /nix/store/gdrs3364ck7ngi8444nh2flli7g1dqz3-gst-plugins-bad-1.12.3-dev...
```
