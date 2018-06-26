From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 22:31:32 +0000
Message-ID: <42631.c400484029@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400484029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=c3b841e9-8995-446d-a041-7f24ab13e7d5)

Attempted: nss

Partial log (click to expand)
```
    fb 07 99 97
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/ahkjn00kzzxfk9kkz41cp31q2ljsmiyp-nss-3.38/bin to /nix/store/1j2fw3kchnmmmfcw9caxpbhz75bav936-nss-3.38-tools/bin
rmdir: failed to remove '/nix/store/ahkjn00kzzxfk9kkz41cp31q2ljsmiyp-nss-3.38': Directory not empty
Moving /nix/store/1j2fw3kchnmmmfcw9caxpbhz75bav936-nss-3.38-tools/bin/nss-config to /nix/store/wx4bkjkq70j91afl2hnbirvvqjp9cqi9-nss-3.38-dev/bin/nss-config
rmdir: failed to remove '/nix/store/1j2fw3kchnmmmfcw9caxpbhz75bav936-nss-3.38-tools/bin': Directory not empty
Moving /nix/store/ahkjn00kzzxfk9kkz41cp31q2ljsmiyp-nss-3.38/lib/libcrmf.a to /nix/store/wx4bkjkq70j91afl2hnbirvvqjp9cqi9-nss-3.38-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/ahkjn00kzzxfk9kkz41cp31q2ljsmiyp-nss-3.38/lib': Directory not empty
/nix/store/ahkjn00kzzxfk9kkz41cp31q2ljsmiyp-nss-3.38
```
