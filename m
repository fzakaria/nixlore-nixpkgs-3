From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Major update of various JetBrains IDEs
Date: Sun, 08 Apr 2018 10:44:28 +0000
Message-ID: <38229.c379540253@nixpkgs.nixlore.dev>
In-Reply-To: <38229@nixpkgs.nixlore.dev>
References: <38229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38229#issuecomment-379540253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-shell -p goland
...
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/lib/jexec
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/rmid
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/keytool
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/unpack200
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/orbd
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/policytool
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/jjs
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/rmiregistry
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/servertool
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/java
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/tnameserv
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/jre64/bin/pack200
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/lib/libpty/linux/x86/libpty.so
shrinking /nix/store/d8a22p9a91ml2xaizjnfah48afg3f7pw-goland-2018.1/goland-2018.1/lib/libpty/linux/x86_64/libpty.so
missing filename
builder for '/nix/store/d1w1x2i25zdivjbbcjcb0i603qmxxx9w-goland-2018.1.drv' failed with exit code 1
error: build of '/nix/store/d1w1x2i25zdivjbbcjcb0i603qmxxx9w-goland-2018.1.drv' failed
```
