From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: init at 0.1.1
Date: Fri, 20 Oct 2017 13:41:49 +0000
Message-ID: <30598.c338210060@nixpkgs.nixlore.dev>
In-Reply-To: <30598@nixpkgs.nixlore.dev>
References: <30598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30598#issuecomment-338210060
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ci job fails with

> error: while querying the derivation named ‘zig-0.1.1’:
while evaluating the attribute ‘cmakeFlags’ of the derivation ‘zig-0.1.1’ at /tmp/nix-build-nixpkgs-tarball-18.03pre1234.abcdef.drv-0/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘cc.libc.dev’ at /tmp/nix-build-nixpkgs-tarball-18.03pre1234.abcdef.drv-0/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:100:12:
attribute ‘dev’ missing, at /tmp/nix-build-nixpkgs-tarball-18.03pre1234.abcdef.drv-0/nixpkgs/pkgs/development/compilers/zig/default.nix:17:31
