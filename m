From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (Does not work yet) Build wxMac 2.8.12 on OS X Snow Leopard (10.6.8).
Date: Sat, 13 Apr 2013 17:19:37 +0000
Message-ID: <453.c16337028@nixpkgs.nixlore.dev>
In-Reply-To: <453@nixpkgs.nixlore.dev>
References: <453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453#issuecomment-16337028
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when try to run "gcc -V" in preConfigure step i get:

```
gcc: couldn't run '/nix/store/kqh5pvhld3j3wd544k7vhmbkd84552fm-gcc-apple-4.2.1.5666.3/bin/x86_64-apple-darwin10-gcc--B/nix/store/kqh5pvhld3j3wd544k7vhmbkd84552fm-gcc-apple-4.2.1.5666.3/lib64': No such file or directory
```

this is also the error with which ./configure is falling. something strange going on with gccApple. anybody with some cool advice?
