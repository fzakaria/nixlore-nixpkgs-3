From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_gimp:_2.10.12_=E2=86=92_2.10.14?=
Date: Sun, 03 Nov 2019 16:39:02 +0000
Message-ID: <72386.c549155526@nixpkgs.nixlore.dev>
In-Reply-To: <72386@nixpkgs.nixlore.dev>
References: <72386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72386#issuecomment-549155526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
../gegl/opencl/cl_gl.h:37:10: fatal error: 'OpenGL/CGLDevice.h' file not found
#include <OpenGL/CGLDevice.h>
         ^~~~~~~~~~~~~~~~~~~~
```
```
jtojnar ,locate CGLDevice.h
{^_^} Couldn't find in any packages
```
:woman_shrugging: @NixOS/darwin-maintainers
