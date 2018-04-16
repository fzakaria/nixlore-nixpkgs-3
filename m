From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 16 Apr 2018 05:02:28 +0000
Message-ID: <38624.c381480517@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-381480517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38624&attempt_id=1487e232-1bea-4d7f-9da5-16b9718787b9)

Attempted: gdb, lldb, xcbuild

Partial log (click to expand)
```
  /nix/store/yr20falfjsiczglc1y6bi8jm2shmd3bf-llvm-5.0.1-lib
copying path '/nix/store/yr20falfjsiczglc1y6bi8jm2shmd3bf-llvm-5.0.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/h1wzgamdwdphbgk4mxxnkn82inbsxkzz-xcbuild-0.1.2-pre' from 'https://cache.nixos.org'...
copying path '/nix/store/0crd5c951217xbgsdm1jkpqzbq69mlr8-gperf-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/00bhyvb34bym77q6vyy4i8k3izjppma4-nixpkgs.xctoolchain' from 'https://cache.nixos.org'...
copying path '/nix/store/mn2lqfwq6qvfz0nhy7vrsm7zg6q8dlnq-xcbuild-wrapper-0.1.2-pre' from 'https://cache.nixos.org'...
copying path '/nix/store/y02cf16x2wr7kagbyijbkx815ndazy4b-lldb-5.0.1' from 'https://cache.nixos.org'...
/nix/store/q2w8mjqwi0ycira8nm09xrdgqqs8yp50-gdb-8.1
/nix/store/y02cf16x2wr7kagbyijbkx815ndazy4b-lldb-5.0.1
/nix/store/mn2lqfwq6qvfz0nhy7vrsm7zg6q8dlnq-xcbuild-wrapper-0.1.2-pre
```
