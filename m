From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.musicbrainzngs: 0.5 -> 0.6
Date: Wed, 24 Oct 2018 07:46:13 +0000
Message-ID: <48968.c432549140@nixpkgs.nixlore.dev>
In-Reply-To: <48968@nixpkgs.nixlore.dev>
References: <48968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48968#issuecomment-432549140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48968&attempt_id=95384ed7-b96f-4f3f-93d9-d111c0c56af0)

Attempted: python36Packages.musicbrainzngs

Partial log (click to expand)
```
  File "/build/musicbrainzngs-0.6/test/test_mbxml.py", line 25, in test_make_tag_request
    self.assertEqual(expected, xml)
AssertionError: b'<ns0:metadata xmlns:ns0="http://musicbr[252 chars]ata>' != None

----------------------------------------------------------------------
Ran 121 tests in 10.024s

FAILED (failures=1, errors=2)
builder for '/nix/store/ngdcswa78rqr5jipk6g23gzkm2d5ncpx-python3.6-musicbrainzngs-0.6.drv' failed with exit code 1
error: build of '/nix/store/ngdcswa78rqr5jipk6g23gzkm2d5ncpx-python3.6-musicbrainzngs-0.6.drv' failed
```
