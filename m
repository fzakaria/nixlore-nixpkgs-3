From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: security updates
Date: Tue, 20 Nov 2018 16:16:05 +0000
Message-ID: <50846.c440331654@nixpkgs.nixlore.dev>
In-Reply-To: <50846@nixpkgs.nixlore.dev>
References: <50846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50846#issuecomment-440331654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50846&attempt_id=f3cbd45d-c1e4-4fe6-bd97-1a964842b084)

Attempted: openssl, openssl_1_1

Partial log (click to expand)
```
unpacking source archive /nix/store/z9rigqjgr0662z4cx0jnimgpb69x1058-openssl-1.1.1a.tar.gz
source root is openssl-1.1.1a
setting SOURCE_DATE_EPOCH to timestamp 1542720942 of file openssl-1.1.1a/util/unlocal_shlib.com.in
patching sources
applying patch /nix/store/ax9gk8hdvwm1nl19fd9j6g9gd1wj0vgk-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
Hunk #1 FAILED at 97.
1 out of 1 hunk FAILED -- saving rejects to file crypto/x509/by_file.c.rej
builder for '/nix/store/91cdlkpc51yqsf2mkrrdj0jw22lwbb8v-openssl-1.1.1a.drv' failed with exit code 1
error: build of '/nix/store/91cdlkpc51yqsf2mkrrdj0jw22lwbb8v-openssl-1.1.1a.drv' failed
```
