From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: init at 2.2.2
Date: Fri, 24 Aug 2018 08:52:32 +0000
Message-ID: <45557.c415696625@nixpkgs.nixlore.dev>
In-Reply-To: <45557@nixpkgs.nixlore.dev>
References: <45557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45557#issuecomment-415696625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45557&attempt_id=24b8494b-f03a-4001-8ff0-8469bd8e7cb9)

Attempted: python2.pkgs.bjoern, python3.pkgs.bjoern

Partial log (click to expand)
```
writing manifest file 'bjoern.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-3.6/_bjoern.cpython-36m-x86_64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/qpw398hxs2g1r1xlcy32d92fpk534zsg-python2.7-bjoern-2.2.2
/nix/store/f3i3imxp7plma0avv36j26yz2rxigixh-python3.6-bjoern-2.2.2
```
