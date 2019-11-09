From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: 19.03b0 -> 19.10b0
Date: Sat, 09 Nov 2019 19:04:08 +0000
Message-ID: <73053.r314572843@nixpkgs.nixlore.dev>
In-Reply-To: <73053@nixpkgs.nixlore.dev>
References: <73053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73053#pullrequestreview-314572843
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM

failures are unrelated to this package bump, I'm making PRs to fix them
```
[32 built (7 failed), 587 copied (2080.0 MiB), 487.4 MiB DL]
error: build of '/nix/store/p5jkg3axp157jw1yvw06wwdff1skj8rq-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73053
1 package are marked as broken and were skipped:
bareos

4 package failed to build:
datasette fava python38Packages.datasette python38Packages.pyls-black

30 package were build:
ceph ceph-client flexget git-revise libceph mnemosyne python37Packages.black python37Packages.bugseverywhere python37Packages.cheroot python37Packages.cherrypy python37Packages.portend python37Packages.pyalgotrade python37Packages.pyls-black python37Packages.pytest-black python37Packages.stumpy python37Packages.uarray python37Packages.ws4py python37Packages.zerobin python38Packages.black python38Packages.bugseverywhere python38Packages.cheroot python38Packages.cherrypy python38Packages.git-revise python38Packages.portend python38Packages.pyalgotrade python38Packages.pytest-black python38Packages.uarray python38Packages.ws4py python38Packages.zerobin sambaFull
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
