From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sat, 17 Mar 2018 12:25:15 +0000
Message-ID: <37141.r104764962@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#pullrequestreview-104764962
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unpacking sources
unpacking source archive /nix/store/fm0d4jibbgsi3dpr0s685m5h254pdhsq-python-2.7.14
source root is python-2.7.14
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file python-2.7.14/share/man/man1/python2.7.1.gz
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
/nix/store/0igxxngigjgfkgg3cw547n92b8bpg6b1-stdenv-darwin/setup: line 1233: patchelf: command not found
builder for '/nix/store/6agv8zz900y5v6kah1nhllrx9pgjy10z-python2.7-tkinter-2.7.14.drv' failed with exit code 127
error: build of '/nix/store/6agv8zz900y5v6kah1nhllrx9pgjy10z-python2.7-tkinter-2.7.14.drv' on 'ssh://mac1' failed: builder for '/nix/store/6agv8zz900y5v6kah1nhllrx9pgjy10z-python2.7-tkinter-2.7.14.drv' failed with exit code 127
builder for '/nix/store/6agv8zz900y5v6kah1nhllrx9pgjy10z-python2.7-tkinter-2.7.14.drv' failed with exit code 1
error: build of '/nix/store/6agv8zz900y5v6kah1nhllrx9pgjy10z-python2.7-tkinter-2.7.14.drv' failed
```
