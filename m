From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Tue, 13 Nov 2018 19:48:12 +0000
Message-ID: <50286.c438411219@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-438411219
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
20: Test command: /home/jtojnar/projects/nixpkgs/lib2geom-1.0.0/build/src/tests/implicitization-test
20: Test timeout computed to be: 10000000
20: /home/jtojnar/projects/nixpkgs/lib2geom-1.0.0/build/src/tests/implicitization-test: error while loading shared libraries: libgtest.so: cannot open shared object file: No such file or directory
20/20 Test #20: implicitization-test .............***Failed    0.00 sec
```

```ShellSession
$ ldd lib2geom-1.0.0/build/src/tests/implicitization-test
	linux-vdso.so.1 (0x00007ffcd334b000)
	[…]
	libgtest.so => not found
```
