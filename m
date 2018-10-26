From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: 0.6.1 -> 0.7.0
Date: Fri, 26 Oct 2018 17:24:32 +0000
Message-ID: <49135.c433482749@nixpkgs.nixlore.dev>
In-Reply-To: <49135@nixpkgs.nixlore.dev>
References: <49135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49135#issuecomment-433482749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49135&attempt_id=dc478b1c-0846-430c-aa30-e34bdf3a1e4f)

Attempted: soapysdr-with-plugins

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0
shrinking /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0/lib/python3.6/site-packages/_SoapySDR.so
shrinking /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0/lib/libSoapySDR.so.0.7.0
shrinking /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0/bin/SoapySDRUtil
gzipping man pages under /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0/lib  /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0/bin
patching script interpreter paths in /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0
checking for references to /build in /nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0...
/nix/store/6bcz3z22c29xksi34wbk2hb2xkv2iqxr-soapysdr-0.7.0
```
