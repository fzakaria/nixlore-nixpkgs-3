From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: 2.10.0 -> 2.10.1
Date: Tue, 27 Feb 2018 06:33:44 +0000
Message-ID: <35831.c368762692@nixpkgs.nixlore.dev>
In-Reply-To: <35831@nixpkgs.nixlore.dev>
References: <35831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35831#issuecomment-368762692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35831&attempt_id=7cb3af4d-9f68-4a7c-ba39-374ddc121e6d)

Partial log (click to expand)
```
shrinking /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/lib/liblttng-ust-fd.so.0.0.0
shrinking /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/lib/liblttng-ust-ctl.so.4.0.0
shrinking /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/lib/liblttng-ust.so.0.0.0
shrinking /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/lib/liblttng-ust-tracepoint.so.0.0.0
gzipping man pages under /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/lib  /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1/bin
patching script interpreter paths in /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1
checking for references to /build in /nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1...
/nix/store/madjsh4h3db4xmawqallc11w3902akp5-lttng-ust-2.10.1
```
