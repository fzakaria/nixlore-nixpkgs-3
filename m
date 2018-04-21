From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-{unlimited,xt}: fix darwin
Date: Sat, 21 Apr 2018 19:10:33 +0000
Message-ID: <39310.c383321041@nixpkgs.nixlore.dev>
In-Reply-To: <39310@nixpkgs.nixlore.dev>
References: <39310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39310#issuecomment-383321041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39310&attempt_id=42a0641d-13e0-4219-a2fc-1665f66d5eda)

Attempted: altcoins.bitcoin-unlimited, altcoins.bitcoin-xt

Partial log (click to expand)
```
  /nix/store/8gcnkhm8xm1qa5w2dkzpzpdq3aifk4kx-miniupnpc-1.9.20160209
  /nix/store/kw5w3hrzlwk9j422plgscmwv5c5970ra-bitcoin-xt-0.11H
  /nix/store/qn8hpaamvr11w9p5hcx7cnhac3w4fz6m-db-4.8.30
copying path '/nix/store/qn8hpaamvr11w9p5hcx7cnhac3w4fz6m-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/8bb4rdjslwcpg1dz1falrr5gilr9nldb-boost-1.65.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8gcnkhm8xm1qa5w2dkzpzpdq3aifk4kx-miniupnpc-1.9.20160209' from 'https://cache.nixos.org'...
copying path '/nix/store/7jk8dcvlwzzwhb31p0yw13va629whm8q-bitcoin-unlimited-1.0.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kw5w3hrzlwk9j422plgscmwv5c5970ra-bitcoin-xt-0.11H' from 'https://cache.nixos.org'...
/nix/store/7jk8dcvlwzzwhb31p0yw13va629whm8q-bitcoin-unlimited-1.0.3.0
/nix/store/kw5w3hrzlwk9j422plgscmwv5c5970ra-bitcoin-xt-0.11H
```
