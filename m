From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Wed, 30 Oct 2019 15:11:09 +0000
Message-ID: <72199.r309283089@nixpkgs.nixlore.dev>
In-Reply-To: <72199@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#pullrequestreview-309283089
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
commits LGTM
amule seems to work

```
[22 built (1 failed), 173 copied (1126.5 MiB), 200.1 MiB DL]
error: build of '/nix/store/8a7irrsqyrf3br506w3x284gi0grx1zc-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72199
3 package are marked as broken and were skipped:
cpp_ethereum ring-daemon tahoe-lafs

1 package failed to build:
ethminer

11 package were build:
amule amuleDaemon amuleGui cryfs cryptopp ethash megasync openxray plasma-vault python27Packages.pycryptopp trv
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
