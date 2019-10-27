From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2019-02-26T19-51-46Z -> 2019-10-12T01-39-57Z
Date: Sun, 27 Oct 2019 22:24:29 +0000
Message-ID: <72024.r307598331@nixpkgs.nixlore.dev>
In-Reply-To: <72024@nixpkgs.nixlore.dev>
References: <72024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72024#pullrequestreview-307598331
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work
python packages look good

```
[5 built (2 failed), 3 copied (6.0 MiB), 1.3 MiB DL]
error: build of '/nix/store/slhz3s7zzvwblkv1jyhfpfwcy5324564-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72024
1 package failed to build:
python37Packages.rl-coach

3 package were build:
minio python37Packages.minio python38Packages.minio
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
