From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.0.0 -> 1.1.0
Date: Thu, 18 Oct 2018 06:12:39 +0000
Message-ID: <48653.c430887279@nixpkgs.nixlore.dev>
In-Reply-To: <48653@nixpkgs.nixlore.dev>
References: <48653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48653#issuecomment-430887279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48653&attempt_id=d880a7ec-ac66-4c8d-834e-c8059db36ca6)

Attempted: why3

Partial log (click to expand)
```
shrinking /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/lib/why3/why3server
shrinking /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/lib/ocaml/4.06.1/site-lib/why3/why3extract.cmxs
shrinking /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/lib/ocaml/4.06.1/site-lib/why3/why3.cmxs
shrinking /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/bin/why3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/lib  /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/bin
patching script interpreter paths in /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0
/nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0/lib/why3/why3-call-pvs: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0...
/nix/store/93v22i008n0mp65ixxjhx8p75gmwvvvd-why3-1.1.0
```
