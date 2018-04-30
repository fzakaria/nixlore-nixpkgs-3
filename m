From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guake: 3.2.0 -> 3.2.1
Date: Mon, 30 Apr 2018 23:48:49 +0000
Message-ID: <39774.c385561663@nixpkgs.nixlore.dev>
In-Reply-To: <39774@nixpkgs.nixlore.dev>
References: <39774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39774#issuecomment-385561663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39774&attempt_id=a6fb523f-15ac-420a-87a1-b3004b42ccc5)

Attempted: guake

Partial log (click to expand)
```
        install -Dm644 "$f" "//nix/store/p6q5wvny65jwxx2v1gq6gwbnrv587a1n-guake-3.2.1/share/locale/$lb/LC_MESSAGES/guake.mo"; \
done;
# you probably want to execute this target with sudo:
# sudo make install
Installing from on your system is not recommended.
Please prefer you application package manager (apt, yum, ...)
/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: /usr/bin/env: No such file or directory
make: *** [Makefile:77: install-guake] Error 127
builder for '/nix/store/azn6g3bysris2y0xx4z9jd7379arsk2m-guake-3.2.1.drv' failed with exit code 2
error: build of '/nix/store/azn6g3bysris2y0xx4z9jd7379arsk2m-guake-3.2.1.drv' failed
```
