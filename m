From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 04 Apr 2018 19:29:58 +0000
Message-ID: <37196.c378717950@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-378717950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=6a5843ed-8c1c-4f80-bbc1-ace5106807a4)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```

-- Finished cmake --build for pyarrow
Bundling includes: release/include
('Moving built C-extension', 'release/lib.so', 'to build path', '/tmp/nix-build-python2.7-pyarrow-0.9.0.drv-0/apache-arrow-0.9.0/python/pyarrow/lib.so')
('Moving built C-extension', 'release/_parquet.so', 'to build path', '/tmp/nix-build-python2.7-pyarrow-0.9.0.drv-0/apache-arrow-0.9.0/python/pyarrow/_parquet.so')
release/_orc.so
Cython module _orc failure permitted
release/plasma.so
Cython module plasma failure permitted
/nix/store/lglbwb4sq30405ip3h19krsbq314rby6-python2.7-pyarrow-0.9.0
```
