From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL + OpenGL is broken
Date: Sat, 03 Sep 2016 10:25:18 +0000
Message-ID: <18247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18247
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
X11 driver not configured with OpenGL
```

Reproduced 100 % during startup in multiple games, on master and 16.09. See initial discussion at https://github.com/NixOS/nixpkgs/commit/297008b959

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18247
