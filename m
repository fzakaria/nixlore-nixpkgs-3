From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: provide symlink mupdf -> mupdf-x11
Date: Sat, 26 Oct 2019 14:39:20 +0000
Message-ID: <71645.c546608755@nixpkgs.nixlore.dev>
In-Reply-To: <71645@nixpkgs.nixlore.dev>
References: <71645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71645#issuecomment-546608755
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me there already is a mupdf-x11 in the output of mupdf/mupdf.bin?

```
[nixos]$ which mupdf
which: no mupdf in ($PATH)

[ubuntu]$ ls -al $(which mupdf)
-rwxr-xr-x 1 root root 1638 Mär 14  2018 /usr/bin/mupdf*
```

People coming from most other distros (Debian-based, Arch,..) would expect to have a command `mupdf` available after installing the `mupdf`package.
