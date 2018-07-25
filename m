From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD/Pcbnew crashes in OpenGL mode
Date: Wed, 25 Jul 2018 20:03:05 +0000
Message-ID: <44057.c407877541@nixpkgs.nixlore.dev>
In-Reply-To: <44057@nixpkgs.nixlore.dev>
References: <44057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44057#issuecomment-407877541
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can find the `i965_dri.so` from the file system
```
[...]
openat(AT_FDCWD, "/run/opengl-driver/lib/dri/tls/i965_dri.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/dri/i965_dri.so", O_RDONLY|O_CLOEXEC) = 13
openat(AT_FDCWD, "/run/opengl-driver/lib/libdrm_intel.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[...]
```
