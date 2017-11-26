From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: java: relocation error: libresolv.so.2: symbol __resolv_context_get_preinit, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
Date: Sun, 26 Nov 2017 09:52:46 +0000
Message-ID: <32065.c346996214@nixpkgs.nixlore.dev>
In-Reply-To: <32065@nixpkgs.nixlore.dev>
References: <32065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32065#issuecomment-346996214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way:
```
$ echo $LD_LIBRARY_PATH
/run/opengl-driver/lib
$ echo $LD_PRELOAD

```

Also, the error doesn't occur if `Main` is not run from within Eclipse:
```
$ javac Main.java
$ java Main
Hello world!
```
