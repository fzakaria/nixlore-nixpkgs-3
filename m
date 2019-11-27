From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.XlsxWriter: 1.2.1 -> 1.2.6
Date: Wed, 27 Nov 2019 19:02:57 +0000
Message-ID: <74340.r323889540@nixpkgs.nixlore.dev>
In-Reply-To: <74340@nixpkgs.nixlore.dev>
References: <74340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74340#pullrequestreview-323889540
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
executables seem to work

failures related to upstream issues: packages incompatible with python3.8
```
[12 built (1 failed), 19 copied (19.2 MiB), 2.6 MiB DL]
error: build of '/nix/store/9kb6nw2553wmk0if3jrw52i19018s1mp-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74340
2 package failed to build:
python38Packages.canmatrix python38Packages.canopen

11 package were built:
python27Packages.XlsxWriter python27Packages.canmatrix python27Packages.canopen python27Packages.shodan python37Packages.XlsxWriter python37Packages.canmatrix python37Packages.canopen python37Packages.shodan python38Packages.XlsxWriter python38Packages.shodan theharvester
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
