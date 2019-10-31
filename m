From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cherrypy: 18.1.2 -> 18.3.0 and fix tests
Date: Thu, 31 Oct 2019 05:35:35 +0000
Message-ID: <72276.r309656710@nixpkgs.nixlore.dev>
In-Reply-To: <72276@nixpkgs.nixlore.dev>
References: <72276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72276#pullrequestreview-309656710
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
commits LGTM
executables seem to work

```
[17 built (1 failed), 35 copied (51.5 MiB), 12.0 MiB DL]
error: build of '/nix/store/iipkkxm5lq0d35hgbzbn89716ljdq4a3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72276
1 package are marked as broken and were skipped:
bareos

1 package failed to build:
flexget

15 package were build:
ceph ceph-client libceph mnemosyne python37Packages.bugseverywhere python37Packages.cherrypy python37Packages.pyalgotrade python37Packages.ws4py python37Packages.zerobin python38Packages.bugseverywhere python38Packages.cherrypy python38Packages.pyalgotrade python38Packages.ws4py python38Packages.zerobin sambaFull
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
