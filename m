From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.0 -> 3.0.2
Date: Thu, 12 Jul 2018 12:05:42 +0000
Message-ID: <43406.c404489638@nixpkgs.nixlore.dev>
In-Reply-To: <43406@nixpkgs.nixlore.dev>
References: <43406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43406#issuecomment-404489638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43406&attempt_id=de8c9d35-5a31-43ff-9925-7fa7e6025321)

Attempted: libmodsecurity

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libmodsecurity-3.0.2.drv-0/source'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmodsecurity-3.0.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libmodsecurity-3.0.2.drv-0/source'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfpjy1gzq0rqv91yz4ljpx0my7pk5yqq-libmodsecurity-3.0.2/lib  /nix/store/zfpjy1gzq0rqv91yz4ljpx0my7pk5yqq-libmodsecurity-3.0.2/bin
patching script interpreter paths in /nix/store/zfpjy1gzq0rqv91yz4ljpx0my7pk5yqq-libmodsecurity-3.0.2
/nix/store/zfpjy1gzq0rqv91yz4ljpx0my7pk5yqq-libmodsecurity-3.0.2
```
