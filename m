From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: 3.0.7 -> 3.0.10
Date: Tue, 26 Jul 2016 13:29:19 +0000
Message-ID: <17258.c235267249@nixpkgs.nixlore.dev>
In-Reply-To: <17258@nixpkgs.nixlore.dev>
References: <17258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17258#issuecomment-235267249
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks nixos-rebuild on 64-bit systems:

```
$ sudo nixos-rebuild -I nixpkgs=. test
...
error: Package ‘swig-3.0.10’ in ‘/home/bfo/proj/code/forks/nixpkgs/pkgs/development/tools/misc/swig/3.x.nix:27’ is not supported on ‘x86_64-linux’, refusing to evaluate.
```
