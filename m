From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_a -> 20181001_b
Date: Thu, 11 Oct 2018 09:22:50 +0000
Message-ID: <48200.c428884784@nixpkgs.nixlore.dev>
In-Reply-To: <48200@nixpkgs.nixlore.dev>
References: <48200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48200#issuecomment-428884784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48200&attempt_id=6ecdfd59-ad1c-4847-b15d-d74027d5558e)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/libexec/lib/libginc.so
shrinking /nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/libexec/lib/libclassfit.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/libexec  /nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/bin
patching script interpreter paths in /nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b
/nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl -w"
/nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl -w"
/nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl -w"
/nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/7qpln1lxv9x3mdv0286zm4384vbwirrf-gildas-20181001_b...
```
