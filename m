From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Tue, 09 Oct 2018 22:55:11 +0000
Message-ID: <48129.c428380752@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-428380752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=c9500b9d-2239-4a22-87f3-0a5ff3c0b0be)

Attempted: gpgme

Partial log (click to expand)
```
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8z3c2qk6r6g6ch5bvir55cka46nzw3l-gpgme-1.12.0/lib
patching script interpreter paths in /nix/store/b8z3c2qk6r6g6ch5bvir55cka46nzw3l-gpgme-1.12.0
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rj5vsxcg1g42x004k0isy74arl3nivzn-gpgme-1.12.0-dev/lib  /nix/store/rj5vsxcg1g42x004k0isy74arl3nivzn-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/rj5vsxcg1g42x004k0isy74arl3nivzn-gpgme-1.12.0-dev
/nix/store/rj5vsxcg1g42x004k0isy74arl3nivzn-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ar0pp20xp40hicig4girhh7zkgdvw196-gpgme-1.12.0-info
/nix/store/b8z3c2qk6r6g6ch5bvir55cka46nzw3l-gpgme-1.12.0
```
