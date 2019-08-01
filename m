From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rstudio Could not initialize GLX
Date: Thu, 01 Aug 2019 04:54:02 +0000
Message-ID: <65707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65707
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
❯ rstudio 

(process:8169): Gtk-WARNING **: 21:48:01.547: Locale not supported by C library.
	Using the fallback 'C' locale.
Gtk-Message: 21:48:01.574: Failed to load module "canberra-gtk-module"
Gtk-Message: 21:48:01.574: Failed to load module "canberra-gtk-module"
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (8 8 8 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 8 8 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 1 8 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (8 8 8 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 8 8 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 1 8 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig (1 1 1 0)
Could not initialize GLX
[1]    8169 abort (core dumped)  rstudio
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install rstudio with nixpkgs on ubuntu
2. try to run
3. see error above

**Additional context**
I believe this error may be caused by https://github.com/NixOS/nixpkgs/issues/65399

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65707
