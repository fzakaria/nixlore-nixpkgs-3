From: "guillaumekoenig" <guillaumekoenig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encryptr: init at 2.0.0
Date: Tue, 08 Nov 2016 20:53:55 +0000
Message-ID: <20250.c259256448@nixpkgs.nixlore.dev>
In-Reply-To: <20250@nixpkgs.nixlore.dev>
References: <20250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20250#issuecomment-259256448
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I am happy to report that the i386 version works too.

```
[guillaume@nixos:~/Downloads/nixpkgs]$ nix-build ~/Downloads/nixpkgs -A pkgsi686Linux.encryptr
...
[guillaume@nixos:~/Downloads/nixpkgs]$ file ./result/bin/encryptr
./result/bin/encryptr: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/3z36d0iifjz34bkp9g8a78abkgcjqmfk-glibc-2.24/lib/ld-linux.so.2, for GNU/Linux 2.6.24, BuildID[sha1]=510688230552b435be7e2032bd0fb2c184b63b34, stripped
[guillaume@nixos:~/Downloads/nixpkgs]$ ./result/bin/encryptr
...
```
