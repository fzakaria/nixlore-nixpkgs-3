From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 14 May 2018 19:31:39 +0000
Message-ID: <40013.c388935380@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-388935380
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 am running into this as well on a private project.

```
/nix/store/8b0gj3bmcy5bh1zcnhn0146199b3m5kb-clang-wrapper-5.0.1/bin/clang: line 183:
/nix/store/p85m242dg1zd85ln3cg0agx0q1n0n6h0-clang-5.0.1/bin/clang: Argument list too long
```
