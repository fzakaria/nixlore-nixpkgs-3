From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 15:56:10 +0000
Message-ID: <45061.c413243476@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413243476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=95d5ff3b-dabf-43df-ae47-5222dc5d47da)

Attempted: python3Packages.git-annex-adapter

Partial log (click to expand)
```
./nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1801 is still running
  ResourceWarning, source=self)
./nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1988 is still running
  ResourceWarning, source=self)
................
----------------------------------------------------------------------
Ran 27 tests in 2.120s

OK
/nix/store/s4l3lsg5h72wdi3xk765x4zxb91yrd7h-python3.6-git-annex-adapter-0.2.0
```
