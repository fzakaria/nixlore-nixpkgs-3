From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.0.3 -> 2.0.4
Date: Fri, 28 Jul 2017 17:30:06 +0000
Message-ID: <27304.c318715111@nixpkgs.nixlore.dev>
In-Reply-To: <27304@nixpkgs.nixlore.dev>
References: <27304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27304#issuecomment-318715111
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the log:
https://nix-cache.s3.amazonaws.com/log/0vnj58ifhc8b4kpkaq777a7ahp1mcsb8-kbd-2.0.4.drv

It fails in the tests:
```
Making install in tests
make[1]: Entering directory '/build/kbd-2.0.4/tests'
make[2]: Entering directory '/build/kbd-2.0.4/tests'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/kbd-2.0.4/tests'
make[1]: Leaving directory '/build/kbd-2.0.4/tests'
make[1]: Entering directory '/build/kbd-2.0.4'
make[2]: Entering directory '/build/kbd-2.0.4'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/kbd-2.0.4'
make[1]: Leaving directory '/build/kbd-2.0.4'
substitute(): ERROR: Invalid command line argument: /nix/store/8f42syfzv3cpw3jjq96sdzvnclivi783-kbd-2.0.4/bin/unicode_stop
builder for ‘/nix/store/0vnj58ifhc8b4kpkaq777a7ahp1mcsb8-kbd-2.0.4.drv’ failed with exit code 1
```
