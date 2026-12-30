From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: remove dev outputs from runtime closure
Date: Wed, 30 Dec 2026 10:10:25 +0000
Message-ID: <609093.c8217475115@nixpkgs.nixlore.dev>
In-Reply-To: <609093@nixpkgs.nixlore.dev>
References: <609093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609093#issuecomment-8217475115
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took your commit into 2.6.0, and it seemed to have worked:

```
/nix/store/5shrqjgdcpzppzz39k5dmycrjq7hfv3z-check-phase-thread-limit-hook
/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94
/nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib
/nix/store/gj35qqxqynzxagkxnxb3c140xn4kl1zg-blas-3
/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20
/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12
/nix/store/q8amln0kvzwcv50cci6z6m9d24bip6kr-python3.14-numpy-2.6.0
```
