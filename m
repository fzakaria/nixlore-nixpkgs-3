From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.discid: fix darwin build
Date: Sun, 11 Mar 2018 13:39:29 +0000
Message-ID: <36777.c372116325@nixpkgs.nixlore.dev>
In-Reply-To: <36777@nixpkgs.nixlore.dev>
References: <36777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36777#issuecomment-372116325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36777&attempt_id=591fabe2-c2a5-4b99-b85f-fb87b2969551)

Attempted: pythonPackages.discid

Partial log (click to expand)
```
test_invalid_device (test_discid.TestModule) ... ok
test_put_fail (test_discid.TestModule) ... ok
test_put_success (test_discid.TestModule) ... ok
test_version_string (test_discid.TestModule) ... ok

----------------------------------------------------------------------
Ran 11 tests in 0.001s

OK
/nix/store/2xvpdk2zdivzmwg4pgpvxa5wl362arnh-python2.7-discid-1.1.1
```
