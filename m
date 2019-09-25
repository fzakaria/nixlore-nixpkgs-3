From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: Add libssh2 as dependency to support sftp inputs
Date: Wed, 25 Sep 2019 02:24:21 +0000
Message-ID: <69394.r292799488@nixpkgs.nixlore.dev>
In-Reply-To: <69394@nixpkgs.nixlore.dev>
References: <69394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69394#pullrequestreview-292799488
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
executables seem to work ( didn't test sftp use case)

```
[15 built (1 failed)]
error: build of '/nix/store/9vj45al5adv4491vzxmrjg5sdsphf77y-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69394
1 package are marked as broken and were skipped:
tomahawk

1 package failed to build:
obs-linuxbrowser

12 package were build:
cantata elisa libsForQt5.phonon-backend-vlc vlc libsForQt511.phonon-backend-vlc libsForQt511.vlc megaglest minitube obs-studio phonon-backend-vlc strawberry tribler
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
