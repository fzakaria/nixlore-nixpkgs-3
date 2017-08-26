From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickder: 1.0-RC2 -> 1.2.2
Date: Sat, 26 Aug 2017 13:21:10 +0000
Message-ID: <28352.c325126935@nixpkgs.nixlore.dev>
In-Reply-To: <28352@nixpkgs.nixlore.dev>
References: <28352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28352#issuecomment-325126935
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is reproducible:

```
[ 24%] Build Python script RemotePKCS11.py from ASN.1 spec
No such file or directory
make[2]: *** [arpa2/CMakeFiles/RemotePKCS11_asn1_py.dir/build.make:61: python/quick_der/RemotePKCS11.py] Error 1
make[1]: *** [CMakeFiles/Makefile2:2403: arpa2/CMakeFiles/RemotePKCS11_asn1_py.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for ‘/nix/store/krjc6hjs1ps8hrm8ll7j43v4c7qgd6pi-quickder-1.2-2.drv’ failed with exit code 2
error: build of ‘/nix/store/krjc6hjs1ps8hrm8ll7j43v4c7qgd6pi-quickder-1.2-2.drv’ failed
The invocation of "nix-shell -p quickder -p tlspool" failed
```
