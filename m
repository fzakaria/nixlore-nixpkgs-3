From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: fix build
Date: Sat, 04 Nov 2017 14:52:03 +0000
Message-ID: <31245.c341902674@nixpkgs.nixlore.dev>
In-Reply-To: <31245@nixpkgs.nixlore.dev>
References: <31245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31245#issuecomment-341902674
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nox:

```
shrinking RPATHs of ELF executables and libraries in /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1
shrinking /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1/bin/openrct2
gzipping man pages under /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1/share/man/
stripping (with flags -S) in /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1/lib  /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1/bin
patching script interpreter paths in /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1
checking for references to /tmp/nix-build-openrct2-0.1.1.drv-0 in /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1...
/nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1
Result in /tmp/nox-review-z_19kxyc
total 4
lrwxrwxrwx 1 nequi users 58 Nov  4 10:51 result -> /nix/store/zldyja31q6y2fv7w6mx182gj8jf9wkx9-openrct2-0.1.1
```
