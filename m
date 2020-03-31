From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: add prefix to pname
Date: Tue, 31 Mar 2020 01:17:20 +0000
Message-ID: <83656.c606339303@nixpkgs.nixlore.dev>
In-Reply-To: <83656@nixpkgs.nixlore.dev>
References: <83656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83656#issuecomment-606339303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still some kinks to work out though

```
error: attribute 'pname' missing, at /home/jon/.cache/nixpkgs-review/pr-83656/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:106:24
(use '--show-trace' to show detailed location information)
nix eval --json (import /nix/store/9ywlmbslln9va0i2kmbj9gz1bdc40a44-nixpkgs-review-2.2.0/lib/python3.7/site-packages/nixpkgs_review/nix/evalAttrs.nix /tmp/tmp1r2qufsq) failed to run, /tmp/tmp1r2qufsq was stored inspection
https://github.com/NixOS/nixpkgs/pull/83656 failed to build
```
