From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 18:43:07 +0000
Message-ID: <46666.c421449532@nixpkgs.nixlore.dev>
In-Reply-To: <46666@nixpkgs.nixlore.dev>
References: <46666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46666#issuecomment-421449532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46666&attempt_id=8d9cae1b-5aa5-4e10-9afc-11977e368e4f)

Attempted: findutils

Partial log (click to expand)
```
shrinking /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0/bin/find
shrinking /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0/bin/xargs
shrinking /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0/bin/locate
gzipping man pages under /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0/share/man/
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0/libexec  /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0/bin
checking for references to /build in /nix/store/zwq9r65mysj9zrckh7fhhhqqdpr7b0dd-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/f5ayrcxb37dzdc35k63ns0qgxjknkjdl-findutils-4.6.0-info
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/f5ayrcxb37dzdc35k63ns0qgxjknkjdl-findutils-4.6.0-info...
```
