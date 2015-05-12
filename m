From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Tue, 12 May 2015 15:20:13 +0000
Message-ID: <7825.c101318628@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101318628
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant part will be

```
/nix/store/18cbyb968m1313sgxfhgyf2cc85fynmi-stdenv-darwin-boot-1/setup: line 500: xz: command not found
do not know how to unpack source archive /nix/store/262dmrsf8cnv9h915rasjsp77rwxgf49-nghttp2-0.7.13.tar.xz
```

Is there no `xz` in darwin stdenv?
