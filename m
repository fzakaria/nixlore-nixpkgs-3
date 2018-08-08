From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrim: init at 0.5.8
Date: Wed, 08 Aug 2018 22:38:50 +0000
Message-ID: <44756.c411576040@nixpkgs.nixlore.dev>
In-Reply-To: <44756@nixpkgs.nixlore.dev>
References: <44756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44756#issuecomment-411576040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44756&attempt_id=fc346ae7-ee14-47b3-a644-1478d487720f)

Attempted: python2.pkgs.pysrim, python3.pkgs.pysrim

Partial log (click to expand)
```
Requirement already satisfied: numpy>=1.10.0 in /nix/store/ir6kz471ijjc6mpcy0q5690q9jabkwnv-python3.6-numpy-1.14.5/lib/python3.6/site-packages (from pysrim==0.5.8) (1.14.5)
Installing collected packages: pysrim
Successfully installed pysrim-0.5.8
/private/tmp/nix-build-python3.6-pysrim-0.5.8.drv-0/pysrim-0.5.8
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjp589jnjz6q00kpijm52zjb97ahnz25-python3.6-pysrim-0.5.8/lib
patching script interpreter paths in /nix/store/jjp589jnjz6q00kpijm52zjb97ahnz25-python3.6-pysrim-0.5.8
/nix/store/m6w0mviijdi23hg5lbw6cbzr10y066q1-python2.7-pysrim-0.5.8
/nix/store/jjp589jnjz6q00kpijm52zjb97ahnz25-python3.6-pysrim-0.5.8
```
