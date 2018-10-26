From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: 0.6.1 -> 0.7.0
Date: Fri, 26 Oct 2018 08:22:51 +0000
Message-ID: <49135.c433328454@nixpkgs.nixlore.dev>
In-Reply-To: <49135@nixpkgs.nixlore.dev>
References: <49135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49135#issuecomment-433328454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49135&attempt_id=b660678e-21ed-4a3b-ac90-eabd37a90f5b)

Attempted: soapysdr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0
shrinking /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0/bin/SoapySDRUtil
shrinking /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0/lib/python3.6/site-packages/_SoapySDR.so
shrinking /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0/lib/libSoapySDR.so.0.7.0
gzipping man pages under /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0/lib  /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0/bin
patching script interpreter paths in /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0
checking for references to /build in /nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0...
/nix/store/hhnkg59hnjk6gnshzhb70pb74r0nkhyg-soapysdr-0.7.0
```
