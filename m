From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 2.2.1 -> 2.4.0
Date: Wed, 26 Aug 2015 09:48:37 +0000
Message-ID: <9231.c134927817@nixpkgs.nixlore.dev>
In-Reply-To: <9231@nixpkgs.nixlore.dev>
References: <9231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9231#issuecomment-134927817
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the gnome3 nixos test:

```
install -d -m 0755 "/var"/run
install: cannot create directory '/var': Permission denied
Makefile:415: recipe for target 'install-localstatedir' failed
make: *** [install-localstatedir] Error 1
builder for ‘/nix/store/jlgxi0bnpm2s8hhk2a97h9c4aqr7dn14-qemu-2.4.0-x86-only.drv’ failed with exit code 2
```
