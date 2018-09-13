From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zodb: fix tests
Date: Thu, 13 Sep 2018 11:45:12 +0000
Message-ID: <46602.c420978242@nixpkgs.nixlore.dev>
In-Reply-To: <46602@nixpkgs.nixlore.dev>
References: <46602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46602#issuecomment-420978242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46602&attempt_id=44bdcd9e-752b-4ebf-982a-8185e645d984)

Attempted: python36Packages.zodb, python27Packages.zodb, vulnix

Partial log (click to expand)
```

-------------- generated xml file: /build/vulnix-1.7.1/report.xml --------------

----------- coverage: platform linux, python 3.6.6-final-0 -----------
Coverage HTML written to dir htmlcov

========================= 59 passed in 107.01 seconds ==========================
/nix/store/427qn3jpwmskphjrf4a1sk5c09n0kxnm-python3.6-ZODB-5.4.0
/nix/store/0x6yd4vgpynbz73nj1l7caaq7kq65wny-python2.7-ZODB-5.4.0
/nix/store/1syijgvxcic9n68lwm9labhqngzmf9mz-vulnix-1.7.1
```
