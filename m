From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: init at 2.7.4
Date: Sun, 26 Nov 2017 13:09:45 +0000
Message-ID: <32073.r79026699@nixpkgs.nixlore.dev>
In-Reply-To: <32073@nixpkgs.nixlore.dev>
References: <32073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32073#pullrequestreview-79026699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
make -C src all
make[1]: Entering directory '/private/tmp/nix-build-libamqpcpp-2.7.4.drv-0/AMQP-CPP-2.7.4/src'
g++ -Wall -c -I. -std=c++11 -MD -g -fpic -o deferredconsumer.o deferredconsumer.cpp
/nix/store/i6xy9nh39wwzs048hh6fabb2fbqphvya-bash-4.4-p12/bin/bash: g++: command not found
make[1]: *** [Makefile:52: deferredconsumer.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-libamqpcpp-2.7.4.drv-0/AMQP-CPP-2.7.4/src'
make: *** [Makefile:9: all] Error 2
builder for '/nix/store/lr009h2fq2wz9i4b7ljg0flpq4x36jh6-libamqpcpp-2.7.4.drv' failed with exit code 2
error: build of '/nix/store/lr009h2fq2wz9i4b7ljg0flpq4x36jh6-libamqpcpp-2.7.4.drv' failed on ‘mac1’
error: build of ‘/nix/store/lr009h2fq2wz9i4b7ljg0flpq4x36jh6-libamqpcpp-2.7.4.drv’ failed
```
