From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 10 Mar 2018 11:56:58 +0000
Message-ID: <36745.c372024354@nixpkgs.nixlore.dev>
In-Reply-To: <36745@nixpkgs.nixlore.dev>
References: <36745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36745#issuecomment-372024354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36745&attempt_id=c5b0f749-80b3-497b-b36a-f059d77b67e6)

Partial log (click to expand)
```
	 22 - testcsvparser (Child aborted)
	 23 - testrandom (Child aborted)
	 24 - testentrysearcher (Child aborted)
	 25 - testcsvexporter (Child aborted)
	 26 - testykchallengeresponsekey (Child aborted)
	 27 - testdatabase (Child aborted)
Errors while running CTest
make: *** [Makefile:108: test] Error 8
builder for '/nix/store/jvx3bmz59bnl84j6drv408d0hby6kkq9-keepassxc-2.3.1.drv' failed with exit code 2
error: build of '/nix/store/jvx3bmz59bnl84j6drv408d0hby6kkq9-keepassxc-2.3.1.drv' failed
```
