From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Fri, 24 Jan 2020 21:14:34 +0000
Message-ID: <77981.r348228318@nixpkgs.nixlore.dev>
In-Reply-To: <77981@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#pullrequestreview-348228318
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failure is due not supporting poetry case in python3.8 yet
```
[2 built (1 failed), 48 copied (30.8 MiB), 7.9 MiB DL]
error: build of '/nix/store/mlikqdv3rl99vmbwa1ymc8fdyrvnxvi3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77981
1 package failed to build:
python38Packages.aria2p

1 package built:
python37Packages.aria2p
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
