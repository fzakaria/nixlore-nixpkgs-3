From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzy: 0.9 -> 1.0
Date: Mon, 24 Sep 2018 20:26:52 +0000
Message-ID: <47295.c424113059@nixpkgs.nixlore.dev>
In-Reply-To: <47295@nixpkgs.nixlore.dev>
References: <47295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47295#issuecomment-424113059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47295&attempt_id=f5f99258-7578-46e8-a9ad-99f42e5ca687)

Attempted: fzy

Partial log (click to expand)
```
  /nix/store/zjsvpd2swdnap0y9z3gynyszgm60zkan-fzy-1.0.drv
building '/nix/store/p6l5lnbjmhpbd5nzpzwrgfzl1ay85zij-source.drv'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/p6l5lnbjmhpbd5nzpzwrgfzl1ay85zij-source.drv' failed with exit code 254
cannot build derivation '/nix/store/zjsvpd2swdnap0y9z3gynyszgm60zkan-fzy-1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zjsvpd2swdnap0y9z3gynyszgm60zkan-fzy-1.0.drv' failed
```
