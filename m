From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorly: init at 0.4.5
Date: Tue, 14 Jan 2020 23:51:27 +0000
Message-ID: <77679.r342914386@nixpkgs.nixlore.dev>
In-Reply-To: <77679@nixpkgs.nixlore.dev>
References: <77679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77679#pullrequestreview-342914386
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commit LGTM
has test :+1: 

python38 failures are due to pytorch failing on master
```
[10 built (1 failed), 6 copied (46.9 MiB), 40.9 MiB DL]
error: build of '/nix/store/d66c4ssamflzhhrmwrp8dyf8fagjik09-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77679
1 package failed to build:
python38Packages.tensorly

1 package were built:
python37Packages.tensorly
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
