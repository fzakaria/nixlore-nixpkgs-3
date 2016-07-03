From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-5_x: 5.11.1 -> 5.12.0
Date: Sun, 03 Jul 2016 08:18:16 +0000
Message-ID: <16657.c230141591@nixpkgs.nixlore.dev>
In-Reply-To: <16657@nixpkgs.nixlore.dev>
References: <16657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16657#issuecomment-230141591
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis build failed becaus lack of disc space

```
unpacking source archive /nix/store/r0xx78akvbmdl9ssnsvhrz309hbz3kly-node-v5.12.0.tar.xz
tar: node-v5.12.0/deps/openssl/openssl/apps/engine.c: Wrote only 9728 of 10240 bytes
tar: node-v5.12.0/deps/openssl/openssl/apps/errstr.c: Cannot write: No space left on device
tar: node-v5.12.0/deps/openssl/openssl/apps/gendh.c: Cannot write: No space left on device
tar: node-v5.12.0/deps/openssl/openssl/apps/gendsa.c: Cannot write: No space left on device
tar: node-v5.12.0/deps/openssl/openssl/apps/genpkey.c: Cannot write: No space left on device
tar: node-v5.12.0/deps/openssl/openssl/apps/genrsa.c: Cannot write: No space left on device
...
```
