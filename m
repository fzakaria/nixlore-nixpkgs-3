From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Radeonsi card stuck at software rendering
Date: Thu, 14 Jan 2016 09:25:03 +0000
Message-ID: <12380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12380
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I misconfigured my system but can't find the cause.
My OpenGL is stuck at software

```
$glxinfo | grep OpenGL
OpenGL vendor string: X.Org
OpenGL renderer string: Gallium 0.4 on AMD PITCAIRN (DRM 2.43.0, LLVM 3.6.2)
OpenGL version string: 2.1 Mesa 11.0.8
OpenGL shading language version string: 1.30
```

[X.log](https://gist.github.com/anonymous/1c26cfc9fff1416b7986)
[Full config](https://gogs.xndr.de/philipp/nixos-config)

Any help is appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12380
