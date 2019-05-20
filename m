From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: 20181215 -> 20190314 + updated other engine releases and mods
Date: Mon, 20 May 2019 11:33:29 +0000
Message-ID: <61394.c493948737@nixpkgs.nixlore.dev>
In-Reply-To: <61394@nixpkgs.nixlore.dev>
References: <61394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61394#issuecomment-493948737
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen @aanderse could you recheck `bleed` build in this?

I got a hash mismatch on my end (with nix-review):
```ini
hash mismatch in fixed-output derivation '/nix/store/2f3hijxy1h9y5n94414brfd0x2m59gg4-source':
  wanted: sha256:19fjzwgmfdf832c6b1x885kaiyck03kpiba0qpsxvps04i7b3vj4
  got:    sha256:0f1fpf37ms8d7fhlh3rjzsxsk9w23iyi3phs2i7g561292d5rk3l
cannot build derivation '/nix/store/ha01dcp1wsniq9zzhd0b1laxa7ngryb5-openra-bleed-8ee1102.drv': 1 dependencies couldn't be built
```
