From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Tue, 17 Jul 2018 23:32:21 +0000
Message-ID: <43627.c405760649@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#issuecomment-405760649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43627&attempt_id=fb97a758-6442-48a5-bd64-34a799c096ad)

Attempted: python2Packages.pytest, python2Packages.hypothesis

Partial log (click to expand)
```
these paths will be fetched (0.26 MiB download, 1.80 MiB unpacked):
  /nix/store/23i6m85rr562rla0xgvv8lz3ykjny3fw-python2.7-hypothesis-3.45.2
copying path '/nix/store/23i6m85rr562rla0xgvv8lz3ykjny3fw-python2.7-hypothesis-3.45.2' from 'https://cache.nixos.org'...
/nix/store/xqpifc0fr195m5xw8q59zg1d9ci4z515-python2.7-pytest-3.6.2
/nix/store/23i6m85rr562rla0xgvv8lz3ykjny3fw-python2.7-hypothesis-3.45.2
```
