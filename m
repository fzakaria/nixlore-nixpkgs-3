From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging]freeglut: 3.0.0 -> 3.2.1
Date: Wed, 02 Oct 2019 15:01:28 +0000
Message-ID: <70235.c537535102@nixpkgs.nixlore.dev>
In-Reply-To: <70235@nixpkgs.nixlore.dev>
References: <70235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70235#issuecomment-537535102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct, 
```
[08:00:45] jon@jon-desktop /home/jon/projects/nixpkgs (bump-freeglut)
$ nix-build -A freeglut
/nix/store/l1zk7hsb247a6mxbji1qic0yx4k7ikm9-freeglut-3.2.1
[08:00:54] jon@jon-desktop /home/jon/projects/nixpkgs (bump-freeglut)
$ tree ./result-dev
./result-dev
├── include
│   └── GL
│       ├── freeglut_ext.h
│       ├── freeglut.h
│       ├── freeglut_std.h
│       └── freeglut_ucall.h
├── lib
│   ├── cmake
│   │   └── FreeGLUT
│   │       ├── FreeGLUTConfig.cmake
│   │       ├── FreeGLUTConfigVersion.cmake
│   │       ├── FreeGLUTTargets.cmake
│   │       └── FreeGLUTTargets-release.cmake
│   └── pkgconfig
│       └── glut.pc
└── nix-support
    └── propagated-build-inputs
```

EDIT: result-dev here points to 3.2.0 still.... disregard this comment xD
