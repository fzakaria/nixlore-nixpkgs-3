From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Thu, 31 May 2018 19:54:20 +0000
Message-ID: <41328.c393659299@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-393659299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41328&attempt_id=a61f58e6-0e29-4ae5-b61f-753ae474bd88)

Attempted: python27Packages.voluptuous-serialize, python36Packages.voluptuous-serialize

Partial log (click to expand)
```
reading manifest file 'voluptuous_serialize.egg-info/SOURCES.txt'
writing manifest file 'voluptuous_serialize.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/qm3ynjnbkxjx3g7v8hg7xvr7z6isxxc5-python2.7-voluptuous-serialize-1.0.0
/nix/store/vnyzw2qyzr1pf7v71cqplhr3bnpfh6zg-python3.6-voluptuous-serialize-1.0.0
```
