From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glfw broken after move to libglvnd for opengl
Date: Sun, 09 Sep 2018 14:41:23 +0000
Message-ID: <46423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46423
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to use libepoxy gives
```
Error: GLX: Failed to load GLX
```

See https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-419715048

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46423
