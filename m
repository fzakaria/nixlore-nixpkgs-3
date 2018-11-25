From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sage: 8.4 -> 8.5
Date: Sun, 25 Nov 2018 19:05:35 +0000
Message-ID: <51039.c441464002@nixpkgs.nixlore.dev>
In-Reply-To: <51039@nixpkgs.nixlore.dev>
References: <51039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51039#issuecomment-441464002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51039&attempt_id=2a77918c-e459-4152-b423-93c6e922d698)

Attempted: sage.quicktest

Partial log (click to expand)
```
    [0 tests, 0.00 s]
sage -t /nix/store/pvw21b4f480lsaip8iqza4k4iqmcc3az-python-2.7.15-env/lib/python2.7/site-packages/sagenb/notebook/worksheet.py
    [579 tests, 5.48 s]
----------------------------------------------------------------------
All tests passed!
----------------------------------------------------------------------
Total time for all tests: 558.1 seconds
    cpu time: 1630.1 seconds
    cumulative wall time: 1895.7 seconds
/nix/store/0a6y7l2bwskpfix5b9a9calx0svn54f6-sage-tests-8.5.beta4
```
