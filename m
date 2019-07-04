From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: init at 1.0.8
Date: Thu, 04 Jul 2019 02:58:53 +0000
Message-ID: <64276.r257809101@nixpkgs.nixlore.dev>
In-Reply-To: <64276@nixpkgs.nixlore.dev>
References: <64276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64276#pullrequestreview-257809101
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing in the dev output

```
[nix-shell:/home/jon/.cache/nix-review/pr-64276]$ tree ./results/*
./results/mimalloc
└── lib
    ├── libmimalloc.a
    ├── libmimalloc.so
    └── mimalloc.o

1 directory, 3 files
```
