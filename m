From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topgrade: init at 3.4.0
Date: Sun, 17 Nov 2019 22:49:22 +0000
Message-ID: <72976.c554796714@nixpkgs.nixlore.dev>
In-Reply-To: <72976@nixpkgs.nixlore.dev>
References: <72976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72976#issuecomment-554796714
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly I get this error:
```
hash mismatch in fixed-output derivation '/nix/store/np899m2ffgry6l8s1rg82wp2w9fij50g-topgrade-3.3.0-vendor':
  wanted: sha256:0nwhv7j2wbzh6h4jrxsgcyvqi4sj021k74myj5y44asignacvx3i
  got:    sha256:1fpmd4ykczcg830n2mmikcgnzlcfms9ay0yjan37y877bhi9bkh0
cannot build derivation '/nix/store/m1vy5ksc8gcl38lyv6hybylkwfmgr3z1-topgrade-3.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zhsyazyq0x4a1ygcxyib54hifsf94lbr-env.drv': 1 dependencies couldn't be built
```
