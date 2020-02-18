From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 1.1.0 -> 1.6.1
Date: Tue, 18 Feb 2020 07:27:59 +0000
Message-ID: <80403.r360115790@nixpkgs.nixlore.dev>
In-Reply-To: <80403@nixpkgs.nixlore.dev>
References: <80403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80403#pullrequestreview-360115790
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80403
1 package built:
mimalloc
```
outputs look right:
```
[23:25:02] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ tree ./result
./result
└── lib
    ├── libmimalloc.a
    ├── libmimalloc.so -> libmimalloc.so.1.0
    ├── libmimalloc.so.1.0
    └── mimalloc.o

1 directory, 4 files
```
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-80403]$ tree ./results/mimalloc
./results/mimalloc
└── lib
    ├── libmimalloc.a
    ├── libmimalloc.so -> libmimalloc.so.1.6
    ├── libmimalloc.so.1.6
    └── mimalloc.o

1 directory, 4 files
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
