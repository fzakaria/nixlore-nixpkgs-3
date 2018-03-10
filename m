From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: add output "unbundled" for individual certificates
Date: Sat, 10 Mar 2018 23:35:23 +0000
Message-ID: <35588.c372076093@nixpkgs.nixlore.dev>
In-Reply-To: <35588@nixpkgs.nixlore.dev>
References: <35588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35588#issuecomment-372076093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35588&attempt_id=97c9c754-1902-4c30-89ce-1ef08058153e)

Partial log (click to expand)
```
/nix/store/714k9dsgmz73rxzjpvw3lmn815frkby6-nss-cacert-3.34.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/714k9dsgmz73rxzjpvw3lmn815frkby6-nss-cacert-3.34.1
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/714k9dsgmz73rxzjpvw3lmn815frkby6-nss-cacert-3.34.1
checking for references to /build in /nix/store/714k9dsgmz73rxzjpvw3lmn815frkby6-nss-cacert-3.34.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/c3m25m7263pnr3gbqxrnbva4xcf56n0f-nss-cacert-3.34.1-unbundled
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c3m25m7263pnr3gbqxrnbva4xcf56n0f-nss-cacert-3.34.1-unbundled
checking for references to /build in /nix/store/c3m25m7263pnr3gbqxrnbva4xcf56n0f-nss-cacert-3.34.1-unbundled...
```
