From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1_0: Fix CVE-2017-3738
Date: Sun, 07 Jan 2018 00:01:16 +0000
Message-ID: <33544.r87087316@nixpkgs.nixlore.dev>
In-Reply-To: <33544@nixpkgs.nixlore.dev>
References: <33544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33544#pullrequestreview-87087316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
Hunk #4 succeeded at 1331 (offset 10 lines).
Hunk #5 succeeded at 1769 (offset -4 lines).
applying patch /nix/store/ppi54bf8q8qh0svvf0wrxxknqg0aw814-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
Hunk #1 succeeded at 47 (offset -50 lines).
configuring
configure flags: --prefix=/nix/store/2z63585bx5d15bg6xk1cysjgsrnl7ksi-openssl-1.1.0g shared --libdir=lib --openssldir=etc/ssl
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: ./Configure: /usr/bin/env: bad interpreter: Operation not permitted
builder for '/nix/store/w0fz8dz3c4ajmx7pa2pkgnhf7hgyxn9b-openssl-1.1.0g.drv' failed with exit code 126
error: build of '/nix/store/w0fz8dz3c4ajmx7pa2pkgnhf7hgyxn9b-openssl-1.1.0g.drv' failed
```
