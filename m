From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.plotly: 4.0.0 -> 4.1.0
Date: Tue, 20 Aug 2019 18:34:19 +0000
Message-ID: <67090.r277361419@nixpkgs.nixlore.dev>
In-Reply-To: <67090@nixpkgs.nixlore.dev>
References: <67090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67090#pullrequestreview-277361419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 package broken on master)
diff LGTM

```
[8 built (2 failed), 77 copied (754.6 MiB), 105.1 MiB DL]
error: build of '/nix/store/dny0z0ak0d6lgdzngzll2379wmhaisdk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67090
2 package failed to build:
python27Packages.cufflinks python37Packages.cufflinks

7 package were build:
python27Packages.kmapper python27Packages.plotly python37Packages.kmapper python37Packages.optuna python37Packages.plotly python37Packages.scikit-tda theharvester
```
master:
```
$ nix build -f . python27Packages.cufflinks python37Packages.cufflinks
...
[0 built (1 failed), 2 copied (107.3 MiB), 5.5 MiB DL]
error: build of '/nix/store/3v9mfa4rvka6k0a15d480m33vngh0q8x-python2.7-cufflinks-0.15.drv', '/nix/store/4shrb6aky5bzl90b2kn1h8lxb6ib5ibi-python3.7-cufflinks-0.15.drv' failed
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
