From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segmentation fault
Date: Tue, 25 Jun 2019 09:42:37 +0000
Message-ID: <42790.c505369671@nixpkgs.nixlore.dev>
In-Reply-To: <42790@nixpkgs.nixlore.dev>
References: <42790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42790#issuecomment-505369671
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, now it even refuses to launch (latest unstable):

```
./FreeCAD: error while loading shared libraries: libFreeCADGui.so: cannot open shared object file: No such file or directory

$ ldd ./.FreeCAD-wrapped | grep --color=no not
        libFreeCADGui.so => not found
        libFreeCADApp.so => not found
        libFreeCADBase.so => not found
```
