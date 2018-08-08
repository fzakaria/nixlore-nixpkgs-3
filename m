From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.singledispatch: move expression
Date: Wed, 08 Aug 2018 08:57:32 +0000
Message-ID: <44654.c411336634@nixpkgs.nixlore.dev>
In-Reply-To: <44654@nixpkgs.nixlore.dev>
References: <44654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44654#issuecomment-411336634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44654&attempt_id=79c2b4d8-f25e-447c-a479-971df8988680)

Attempted: python2.pkgs.singledispatch, python3.pkgs.singledispatch

Partial log (click to expand)
```
reading manifest template 'MANIFEST.in'
writing manifest file 'singledispatch.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/dq6v1vjjg1i07q7846yz33hv84skb3sf-python2.7-singledispatch-3.4.0.3
/nix/store/7zh5r5b3jb0i6ps7v011q6ycdf27b404-python3.6-singledispatch-3.4.0.3
```
