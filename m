From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Feature/git annex remote google
Date: Tue, 18 Sep 2018 07:50:05 +0000
Message-ID: <46554.c422291502@nixpkgs.nixlore.dev>
In-Reply-To: <46554@nixpkgs.nixlore.dev>
References: <46554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46554#issuecomment-422291502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46554&attempt_id=4f8c0650-78f1-4014-a5f5-4738131d54d5)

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
error: build of '/nix/store/291qgryh7ydbjsgyx3wlxr5090vb3cbj-python2.7-tenacity-5.0.2.drv' failed
```
