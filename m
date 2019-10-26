From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sat, 26 Oct 2019 21:32:52 +0000
Message-ID: <72038.r307544728@nixpkgs.nixlore.dev>
In-Reply-To: <72038@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#pullrequestreview-307544728
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

where are the headers?

```
[nix-shell:/home/jon/.cache/nix-review/pr-72038-1]$ tree ./results/minc2_simple/
./results/minc2_simple/
└── lib
    ├── libminc2-simple.so
    └── libminc2-simple-static.a

1 directory, 2 files
```
there should be a
```
  include/minc2-simple.h
  include/minc2-matrix-ops.h
```
