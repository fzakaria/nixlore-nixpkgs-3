From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Fri, 17 Aug 2018 13:08:24 +0000
Message-ID: <45061.c413859854@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413859854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45061&attempt_id=7f865202-0aea-47ad-94b3-df130790f2b0)

Attempted: python3Packages.git-annex-adapter

Partial log (click to expand)
```
./nix/store/v02kjyb7x10f6afynvmzd5sa1rhfnp4f-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 40050 is still running
  ResourceWarning, source=self)
./nix/store/v02kjyb7x10f6afynvmzd5sa1rhfnp4f-python3-3.6.6/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 40188 is still running
  ResourceWarning, source=self)
...........s....
----------------------------------------------------------------------
Ran 27 tests in 7.736s

OK (skipped=1)
/nix/store/91lh2pjji5y32rny3w51j7vjz86yq7aq-python3.6-git-annex-adapter-0.2.0
```
