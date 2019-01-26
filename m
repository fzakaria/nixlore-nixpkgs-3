From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: 11.0.1 -> 11.0.2 (x86_64-linux only)
Date: Sat, 26 Jan 2019 21:32:40 +0000
Message-ID: <54496.c457867769@nixpkgs.nixlore.dev>
In-Reply-To: <54496@nixpkgs.nixlore.dev>
References: <54496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54496#issuecomment-457867769
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the [tarball](https://hydra.nixos.org/job/nixpkgs/trunk/tarball/all?page=1) build:
> checking Nixpkgs on i686-linux
error: while evaluating the attribute 'handled' at /build/source/pkgs/stdenv/generic/check-meta.nix:252:7:
while evaluating 'handleEvalIssue' at /build/source/pkgs/stdenv/generic/check-meta.nix:146:28, called from /build/source/pkgs/stdenv/generic/check-meta.nix:253:14:
while evaluating the attribute 'name' at /build/source/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix:50:3:
attribute 'i686' missing, at /build/source/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix:51:54
