From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.protobuf3_2 build is failing
Date: Sat, 01 Jul 2017 15:09:27 +0000
Message-ID: <27016.c312437247@nixpkgs.nixlore.dev>
In-Reply-To: <27016@nixpkgs.nixlore.dev>
References: <27016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27016#issuecomment-312437247
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the issue with Nixpkgs at 6f86a1bd09116a6ad5a07ba040f6d9ddc5caa21e:
```
$ nix-build -A python2.pkgs.protobuf3_2
/nix/store/96bjzvi232xpgip162sd5n0y7vq6g5q7-python2.7-protobuf-3.2.0
```
Maybe transient?
