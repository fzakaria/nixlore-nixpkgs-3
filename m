From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Thu, 31 May 2018 19:54:54 +0000
Message-ID: <41328.c393659542@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-393659542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41328&attempt_id=6ba747e2-3a91-413e-acdd-ba1ed1ea1153)

Attempted: python27Packages.voluptuous-serialize, python36Packages.voluptuous-serialize

Partial log (click to expand)
```
reading manifest file 'voluptuous_serialize.egg-info/SOURCES.txt'
writing manifest file 'voluptuous_serialize.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/1pfq9n4g6q4vy3qdpj7f4dbzcf66bgyb-python2.7-voluptuous-serialize-1.0.0
/nix/store/sfch6xvhqym8wh0kbbxx2rzf0lmm7s3b-python3.6-voluptuous-serialize-1.0.0
```
