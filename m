From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iapws: init at 1.4
Date: Wed, 28 Aug 2019 17:18:57 +0000
Message-ID: <67620.r280979568@nixpkgs.nixlore.dev>
In-Reply-To: <67620@nixpkgs.nixlore.dev>
References: <67620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67620#pullrequestreview-280979568
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (some nit-picks)
leaf package

```
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67620
2 package were build:
python27Packages.iapws python37Packages.iapws
```
closure size is mostly from scipy, which is huge.
```
$ nix path-info -Sh ./results/python37Packages.iapws
/nix/store/b88kmkyzjwxl3hpfvh9gr19ljijgmbl9-python3.7-iapws-1.4  215.5M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
