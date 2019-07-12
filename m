From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] pythonPackages.fipy: init at 3.3
Date: Fri, 12 Jul 2019 21:21:17 +0000
Message-ID: <64643.c511037309@nixpkgs.nixlore.dev>
In-Reply-To: <64643@nixpkgs.nixlore.dev>
References: <64643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64643#issuecomment-511037309
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wd15 what other packages are necessary? The build works now

 - https://github.com/ktchu/LSMLIB and the python module?
 - gmsh? I packaged pygmsh but it looks like it is a different package?
 - mpi4py?
 - tkinter?
 - trillinos and pytrilinos?

You can test this with 

```
nix-shell -I nixpkgs=https://github.com/costrouc/nixpkgs/archive/python-fipy-init.zip -p python3Packages.fipy
```
