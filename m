From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Try to get virtualbox opengl support to work
Date: Sun, 26 Jan 2014 23:38:32 +0000
Message-ID: <1608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1608
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to get opengl to work in virtualbox. 

To reproduce deploy a simple nixos machine with nixops and run (make sure you enable 3D acceleration in display settings first):

```
$ LIBGL_DEBUG=verbose glxinfo
Error: couldn't find RGB GLX visual or fbconfig
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1608
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
