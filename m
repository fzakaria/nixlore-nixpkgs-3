From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.12.7 -> 1.12.8, 1.11.12 -> 1.11.13
Date: Wed, 14 Aug 2019 06:30:39 +0000
Message-ID: <66595.c521119339@nixpkgs.nixlore.dev>
In-Reply-To: <66595@nixpkgs.nixlore.dev>
References: <66595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66595#issuecomment-521119339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different checksum for go 1.12:

```
hash mismatch in fixed-output derivation '/nix/store/mr57wpg9z4685vlmdz15nkb9r7hxvv37-go1.12.8.src.tar.gz':
  wanted: sha256:1wamgb1kk379ys6v9vr60lnvrbnr2vvdshx2ahhpc86yzix2yl79
  got:    sha256:164q7i2h6bcc7icyvnjq6djla61fzadvxzxxlbwgqqzz64p2xb8i
```
