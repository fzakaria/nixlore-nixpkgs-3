From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 11:57:25 +0000
Message-ID: <34642.c363401011@nixpkgs.nixlore.dev>
In-Reply-To: <34642@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#issuecomment-363401011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34642&attempt_id=665dfe5d-020d-4641-9c46-7df2003b2cca)

Partial log (click to expand)
```
writing manifest file 'mysqlclient.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/_mysql.cpython-36m-aarch64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/g6mknw0053ila77sfid4vcb4qvb891m0-python2.7-mysqlclient-1.3.12
/nix/store/j0mp03yghzw1dhwdw71x8qnnyqxnqy5m-python3.6-mysqlclient-1.3.12
```
