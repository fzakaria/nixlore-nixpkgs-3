From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 10:25:08 +0000
Message-ID: <19859.c256308220@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256308220
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it has... since 3.8!!! Here we are!

```
bzizou@bart:~/git/irods]$ ls -l /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/math.h
-r--r--r-- 1 root root 45701 Jan  1  1970 /nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1/include/c++/v1/math.h

[bzizou@bart:~/git/irods]$ ls -l /nix/store/wvfsisx6b969z297c3dkb2yikkqxiyfd-libc++-3.7.1/include/c++/v1/math.h
ls: cannot access '/nix/store/wvfsisx6b969z297c3dkb2yikkqxiyfd-libc++-3.7.1/include/c++/v1/math.h': No such file or directory
```
