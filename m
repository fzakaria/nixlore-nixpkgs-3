From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Fri, 17 Aug 2018 13:09:17 +0000
Message-ID: <45061.c413860128@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413860128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=07b71d7b-419a-49f9-bb2c-34893c32ec0e)

Attempted: python3Packages.git-annex-adapter

Partial log (click to expand)
```
./nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1800 is still running
  ResourceWarning, source=self)
./nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1987 is still running
  ResourceWarning, source=self)
................
----------------------------------------------------------------------
Ran 27 tests in 7.406s

OK
/nix/store/s4l3lsg5h72wdi3xk765x4zxb91yrd7h-python3.6-git-annex-adapter-0.2.0
```
