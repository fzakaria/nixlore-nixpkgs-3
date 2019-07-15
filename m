From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS tests on Darwin
Date: Mon, 15 Jul 2019 09:17:09 +0000
Message-ID: <64578.c511329540@nixpkgs.nixlore.dev>
In-Reply-To: <64578@nixpkgs.nixlore.dev>
References: <64578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64578#issuecomment-511329540
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For debugging purposes it would be nice if NixOS tests can be run [interactively](https://nixos.org/nixos/manual/index.html#sec-running-nixos-tests) on darwin, i.e.:

```
$ nix-build my-nixos-test.nix -A driver
$ ./result/bin/nixos-test-driver
``` 

When you do this on NixOS you get a QEMU window per VM with which you interact with the VM. It would be great to have the same feature on OS X.
