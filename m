From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr: 0.5.4 -> 0.6.0
Date: Fri, 05 Oct 2018 08:31:46 +0000
Message-ID: <47907.c427287548@nixpkgs.nixlore.dev>
In-Reply-To: <47907@nixpkgs.nixlore.dev>
References: <47907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47907#issuecomment-427287548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47907&attempt_id=3edd1515-6a6f-438f-88b5-889a3091a20a)

Attempted: rtl-sdr

Partial log (click to expand)
```
shrinking /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/bin/rtl_fm
shrinking /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/bin/rtl_test
shrinking /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/bin/rtl_tcp
shrinking /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/bin/rtl_sdr
shrinking /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/lib/librtlsdr.so.0.6.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/lib  /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0/bin
patching script interpreter paths in /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0
checking for references to /build in /nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0...
/nix/store/rwhhm5cxi7dm74k09hhvr6my3jmr8vdk-rtl-sdr-0.6.0
```
