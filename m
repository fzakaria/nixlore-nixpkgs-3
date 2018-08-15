From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 12:06:26 +0000
Message-ID: <45061.c413178168@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413178168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=099e41ac-28a0-4388-90cb-53a6af90f09c)

Attempted: python3Packages.git-annex-adapter

The following builds were skipped because they don't evaluate on x86_64-linux: python2Packages.git-annex-adapter

Partial log (click to expand)
```
./nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1801 is still running
  ResourceWarning, source=self)
./nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1988 is still running
  ResourceWarning, source=self)
................
----------------------------------------------------------------------
Ran 27 tests in 2.764s

OK
/nix/store/s4l3lsg5h72wdi3xk765x4zxb91yrd7h-python3.6-git-annex-adapter-0.2.0
```
