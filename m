From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: 3.8.3 -> 3.8.4
Date: Wed, 28 Mar 2018 08:10:38 +0000
Message-ID: <37973.c376799732@nixpkgs.nixlore.dev>
In-Reply-To: <37973@nixpkgs.nixlore.dev>
References: <37973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37973#issuecomment-376799732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37973&attempt_id=09550c09-c7ec-4eaa-80a7-70f18615a764)

Attempted: petsc

Partial log (click to expand)
```
REAL             	1004457		1	(0.000%)	0	(0.000%)	
DOUBLE PRECISION	1077227		0	(0.000%)	0	(0.000%)	
COMPLEX          	522814		0	(0.000%)	0	(0.000%)	
COMPLEX16         	552410		0	(0.000%)	0	(0.000%)	

--> ALL PRECISIONS	3156908		1	(0.000%)	0	(0.000%)
Errors while running CTest
builder for ‘/nix/store/s71ik7zam9mc5wpsaj26h6as0bk8g4l0-liblapack-3.4.1.drv’ failed with exit code 8
cannot build derivation ‘/nix/store/8fnrjjkfdyd5ka7l9sna377pgn2vhw6y-petsc-3.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8fnrjjkfdyd5ka7l9sna377pgn2vhw6y-petsc-3.8.4.drv’ failed
```
