From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 0.17 -> 0.18.1
Date: Sat, 20 Apr 2019 16:43:09 +0000
Message-ID: <59923.c485141803@nixpkgs.nixlore.dev>
In-Reply-To: <59923@nixpkgs.nixlore.dev>
References: <59923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59923#issuecomment-485141803
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to open a new or existing cad file on non-NixOS (Ubuntu) with this error:
```
FreeCAD: gl.cpp:2389: const cc_glglue* cc_glglue_instance(int): Assertion `gi->versionstr && "could not call glGetString() -- no current GL context?"' failed.
/home/dev/.nix-profile/bin/nixGLNvidia: line 3:  8594 Aborted                 (core dumped) "$@"
```
Tried: nixGL and LD_LIBRARY_PATH settings.
