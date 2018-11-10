From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add test links
Date: Sat, 10 Nov 2018 03:28:39 +0000
Message-ID: <50026.c437554828@nixpkgs.nixlore.dev>
In-Reply-To: <50026@nixpkgs.nixlore.dev>
References: <50026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50026#issuecomment-437554828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50026&attempt_id=5f6ee702-0b85-4043-843b-6c23440ab228)

Attempted: at, nginx, simp_le

The following builds were skipped because they don't evaluate on aarch64-linux: ammonite

Partial log (click to expand)
```
copying path '/nix/store/xz401h73w1m1dfc5qrx01x25f9qdxmdk-python3.6-pyOpenSSL-18.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x23gx3v59ayjnxh8blwwd9fq886r3j7m-python3.6-josepy-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c3dfdrfyynw4vldw5qdnjdxfpgk1z76s-python3.6-ndg-httpsclient-0.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9z3aqb1qdnl4d220cv5x4428lgaaxi1p-python3.6-urllib3-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/drgwyy9di44fn7380w3xfz86bphfvwqs-python3.6-requests-2.19.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zbaysqbv91nazq6rw7mdhhjnlpcbv8kv-python3.6-acme-0.24.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m7zr6nb8gph0kric44mflshap31zjgy5-simp_le-client-0.9.0' from 'https://cache.nixos.org'...
/nix/store/bsbydv9jpxjbwk3iz7grxm59n8zmlda3-at-3.1.23
/nix/store/lrvny7bp5qfw4lkm6zb0fm75yn9hmhzd-nginx-1.14.0
/nix/store/m7zr6nb8gph0kric44mflshap31zjgy5-simp_le-client-0.9.0
```
