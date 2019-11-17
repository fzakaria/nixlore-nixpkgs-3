From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechatScripts.weechat-matrix: init at unstable-2019-11-10
Date: Sun, 17 Nov 2019 07:06:26 +0000
Message-ID: <73460.r318003916@nixpkgs.nixlore.dev>
In-Reply-To: <73460@nixpkgs.nixlore.dev>
References: <73460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73460#pullrequestreview-318003916
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-reveiw` passes on NixOS (1 python38 failure, but that's an upstream issue)
diff LGTM

```
[1 built (1 failed), 7 copied (49.8 MiB), 10.0 MiB DL]
error: build of '/nix/store/pfs6cdd27064rrldxvl0s982jwb84p6m-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73460
1 package failed to build:
python38Packages.matrix-nio

9 package were build:
matrique mtxclient nheko olm purple-matrix python27Packages.python-olm python37Packages.matrix-nio python37Packages.python-olm python38Packages.python-olm
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
