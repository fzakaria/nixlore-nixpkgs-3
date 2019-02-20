From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: 5.5.2 -> 5.6.0
Date: Wed, 20 Feb 2019 08:15:02 +0000
Message-ID: <56041.c465470424@nixpkgs.nixlore.dev>
In-Reply-To: <56041@nixpkgs.nixlore.dev>
References: <56041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56041#issuecomment-465470424
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I was not clear. Yes it builds fine and the error is in runtime. On my machine the GPU driver does not provide OpenGL 3.2:
`$ glxinfo | grep "\(renderer\|version\)"`

OpenGL renderer string: NV43
GLX version: 1.4
    Max core profile version: 0.0
    Max compat profile version: 2.1
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 2.0
OpenGL version string: 2.1 Mesa 18.3.1
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 1.0.16
