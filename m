From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolock: init at 0.14.1
Date: Wed, 02 Oct 2019 15:12:26 +0000
Message-ID: <70167.r296316425@nixpkgs.nixlore.dev>
In-Reply-To: <70167@nixpkgs.nixlore.dev>
References: <70167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70167#pullrequestreview-296316425
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70167
1 package were build:
protolock
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-70167]$ tree ./results/protolock
./results/protolock
└── bin
    └── protolock

1 directory, 1 file
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
