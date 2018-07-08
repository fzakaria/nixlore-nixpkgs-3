From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Sun, 08 Jul 2018 07:04:11 +0000
Message-ID: <43190.c403267529@nixpkgs.nixlore.dev>
In-Reply-To: <43190@nixpkgs.nixlore.dev>
References: <43190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43190#issuecomment-403267529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43190&attempt_id=2e3da276-2008-4f42-8c60-46167082f05c)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[1]: Leaving directory '/private/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/99y0yk7imln93flfc7hsndg780j8qwys-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/99y0yk7imln93flfc7hsndg780j8qwys-libyaml-0.2.1
/nix/store/99y0yk7imln93flfc7hsndg780j8qwys-libyaml-0.2.1
```
