From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 6.4.10 -> 8.0.2
Date: Sat, 22 Feb 2020 21:48:57 +0000
Message-ID: <80607.c590001562@nixpkgs.nixlore.dev>
In-Reply-To: <80607@nixpkgs.nixlore.dev>
References: <80607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80607#issuecomment-590001562
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Builds on MacOS


**Issue:** The version of croc reported by output does not match 6.4.11. See...
```sh
-> nix-build -A croc .
/nix/store/ips47s5xbj0cw1dwziff7n4mxyjs670d-croc-6.4.11
-> ./result/bin/croc --version
croc version v6.4.10-073569f
```
@equirosa Please check if the same occurs on Linux.
**Avoid merging until this is resolved.**
