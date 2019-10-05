From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Invidious: init
Date: Sat, 05 Oct 2019 04:12:37 +0000
Message-ID: <67664.c538614566@nixpkgs.nixlore.dev>
In-Reply-To: <67664@nixpkgs.nixlore.dev>
References: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664#issuecomment-538614566
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well damn, the hash changed again:
```
hash mismatch in fixed-output derivation '/nix/store/idrw7vk3j8dvyxh2yjdnnmq6ildbyvq4-invidious':
  wanted: sha256:1z3s9qq6bzzgwjyijffy46cby2f8n03461a0ykpwsjhlyd9ls8bf
  got:    sha256:1y062ngy0wi6aa4bnz68c6jniy6c6bmz6lcvh40gz7c85rwqm23g
```

@jonringer Do you happen to have the previous path still? Would love if you could upload it so we can check the difference:
```
nix-store --export /nix/store/j02fmn53mbpgmw4ff1m430i62sspy80d-invidious > exported
```
