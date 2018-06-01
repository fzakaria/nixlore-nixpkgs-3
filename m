From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Git: init at 0.42
Date: Fri, 01 Jun 2018 09:58:58 +0000
Message-ID: <41349.c393834128@nixpkgs.nixlore.dev>
In-Reply-To: <41349@nixpkgs.nixlore.dev>
References: <41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41349#issuecomment-393834128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41349&attempt_id=86e2a4ec-1a87-47ca-ab24-90d7bc65e813)

Attempted: perlPackages.Git

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/x2hs7r21991b18bwk4zb4phfhvrwphl6-perl-Git-0.42/share/man/man3 to /nix/store/h4ivzfcgm0zg2rz0j5pks3g37fz40w63-perl-Git-0.42-devdoc/share/man/man3
Removing empty /nix/store/x2hs7r21991b18bwk4zb4phfhvrwphl6-perl-Git-0.42/share/man/ and (possibly) its parents
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2hs7r21991b18bwk4zb4phfhvrwphl6-perl-Git-0.42/lib
patching script interpreter paths in /nix/store/x2hs7r21991b18bwk4zb4phfhvrwphl6-perl-Git-0.42
gzipping man pages under /nix/store/h4ivzfcgm0zg2rz0j5pks3g37fz40w63-perl-Git-0.42-devdoc/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/h4ivzfcgm0zg2rz0j5pks3g37fz40w63-perl-Git-0.42-devdoc
/nix/store/x2hs7r21991b18bwk4zb4phfhvrwphl6-perl-Git-0.42
```
