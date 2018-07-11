From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0+beta20 -> 1.0.0
Date: Wed, 11 Jul 2018 18:58:26 +0000
Message-ID: <43310.c404275543@nixpkgs.nixlore.dev>
In-Reply-To: <43310@nixpkgs.nixlore.dev>
References: <43310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43310#issuecomment-404275543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43310&attempt_id=631dcd99-c033-4c7a-bf6f-e4854eb41601)

Attempted: jbuilder

Partial log (click to expand)
```
installing
Processing file dune.install as dune.
post-installation fixup
moving /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/man to /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/share/man
moving /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/doc to /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/share/doc
gzipping man pages under /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/lib  /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0/bin
patching script interpreter paths in /nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0
/nix/store/sqkdf0pz0h3ihcnn4wka6jhm4k78qvdv-jbuilder-1.0.0
```
