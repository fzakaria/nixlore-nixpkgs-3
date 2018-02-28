From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.10.0 -> 0.11.0
Date: Wed, 28 Feb 2018 04:46:43 +0000
Message-ID: <36056.c369120405@nixpkgs.nixlore.dev>
In-Reply-To: <36056@nixpkgs.nixlore.dev>
References: <36056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36056#issuecomment-369120405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36056&attempt_id=2a0ca17a-5f1b-498a-8e13-c8cfbcbab73a)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0
shrinking /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/bin/thrift
shrinking /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/lib/python2.7/site-packages/thrift/protocol/fastbinary.so
shrinking /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/lib/libthrift-0.11.0.so
shrinking /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/lib/libthriftz-0.11.0.so
shrinking /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/lib/libthriftnb-0.11.0.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/lib  /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0/bin 
patching script interpreter paths in /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0
checking for references to /tmp/nix-build-thrift-0.11.0.drv-0 in /nix/store/3vw7qlk7mlknydvnfps6wsp1wqrmcv08-thrift-0.11.0...
```
