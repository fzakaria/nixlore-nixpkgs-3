From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: kafka patch for 18.03
Date: Sat, 03 Mar 2018 17:21:02 +0000
Message-ID: <36257.c370164282@nixpkgs.nixlore.dev>
In-Reply-To: <36257@nixpkgs.nixlore.dev>
References: <36257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36257#issuecomment-370164282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36257&attempt_id=a2a080a5-81d6-45be-9116-beb8901517cd)

Partial log (click to expand)
```
shrinking /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/lib/collectd/table.so
shrinking /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/lib/collectd/curl_json.so
shrinking /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/lib/collectd/lvm.so
gzipping man pages under /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/lib  /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/bin  /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/sbin 
patching script interpreter paths in /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0
checking for references to /tmp/nix-build-collectd-5.8.0.drv-0 in /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0...
moving /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/sbin/* to /nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0/bin
/nix/store/y3a8s54zgjkr3s3c4ixfm30gbb6ncavv-collectd-5.8.0
```
