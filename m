From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Wed, 28 Dec 2016 14:45:34 +0000
Message-ID: <5051.c269486270@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-269486270
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. unfortunately I have both, and it still didn't help...

```
glxinfo| grep "renderer string"
OpenGL renderer string: Gallium 0.4 on llvmpipe (LLVM 3.9, 256 bits)
```
