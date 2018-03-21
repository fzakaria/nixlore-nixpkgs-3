From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdv: init at 1.6.3
Date: Wed, 21 Mar 2018 15:26:43 +0000
Message-ID: <37495.c374978494@nixpkgs.nixlore.dev>
In-Reply-To: <37495@nixpkgs.nixlore.dev>
References: <37495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37495#issuecomment-374978494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37495&attempt_id=c92fb424-ce61-4478-8062-10d8790603a7)

Attempted: python2.pkgs.mdv, python3.pkgs.mdv

Partial log (click to expand)
```
writing manifest file 'mdv.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
!! Could not derive your terminal width !!
/nix/store/y6ssnyd9xfs48maaqn9y3wz6z06x25jr-python2.7-mdv-1.6.3
/nix/store/p2lx7g32z8slwb86vakxy7920sp84qj8-python3.6-mdv-1.6.3
```
