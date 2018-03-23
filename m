From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 23 Mar 2018 18:36:18 +0000
Message-ID: <37196.c375761618@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-375761618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=eae9a00e-32e8-48f6-a3df-ea7ee4befb28)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
Ran 98 tests in 4.771s

OK
-- Finished cmake --build for pyarrow
Bundling includes: release/include
('Moving built C-extension', 'release/lib.so', 'to build path', '/build/apache-arrow-0.8.0/python/pyarrow/lib.so')
('Moving built C-extension', 'release/_parquet.so', 'to build path', '/build/apache-arrow-0.8.0/python/pyarrow/_parquet.so')
release/plasma.so
Cython module plasma failure permitted
/nix/store/fjayjw5p18s3rcdmb8lyvcw51j74jak7-python2.7-pyarrow-0.8.0
```
