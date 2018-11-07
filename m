From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uriparser: 0.9.0 backport to 18.09
Date: Wed, 07 Nov 2018 09:23:32 +0000
Message-ID: <49586.c436558955@nixpkgs.nixlore.dev>
In-Reply-To: <49586@nixpkgs.nixlore.dev>
References: <49586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49586#issuecomment-436558955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49586&attempt_id=240a7247-cf8e-4081-88eb-e437086876f6)

Attempted: uriparser, mumble, mxnet

Partial log (click to expand)
```
make[1]: Leaving directory '/build/uriparser-0.9.0/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0
shrinking /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0/lib/liburiparser.so.1.0.23
shrinking /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0/bin/uriparse
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0/lib  /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0/bin
patching script interpreter paths in /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0
checking for references to /build in /nix/store/5ic4f66678rcbqi1z71va6qc87lbzqh2-uriparser-0.9.0...
error: build of '/nix/store/b13n8gjz82ipbj5g0yw8pdy1wp3xgnh7-mxnet-1.2.1.drv' failed
```
