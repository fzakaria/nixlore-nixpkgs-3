From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 07:50:08 +0000
Message-ID: <46554.c422291522@nixpkgs.nixlore.dev>
In-Reply-To: <46554@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#issuecomment-422291522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46554&attempt_id=8b3398fa-d419-42ee-bfcb-5971cefbf0f2)

Attempted: gitAndTools.git-annex-remote-googledrive, python27Packages.annexremote, python27Packages.pydrive, python27Packages.tenacity, python36Packages.annexremote, python36Packages.pydrive, python36Packages.tenacity

Partial log (click to expand)
```
reading manifest file 'git_annex_remote_googledrive.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'git_annex_remote_googledrive.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
error: build of '/nix/store/1zlfj2iz218g6drjndd9xchvci4gf8xm-python2.7-tenacity-5.0.2.drv' failed
```
