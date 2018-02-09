From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] virtualbox update for linux 4.15
Date: Fri, 09 Feb 2018 10:33:01 +0000
Message-ID: <34758.c364397152@nixpkgs.nixlore.dev>
In-Reply-To: <34758@nixpkgs.nixlore.dev>
References: <34758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34758#issuecomment-364397152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34758&attempt_id=d10ea607-ffba-45de-8d31-1ea34511feed)

Partial log (click to expand)
```
  /nix/store/zxyvjgijq5fp44qblc9rkrwgz9d47g8p-binutils-2.28.1
  /nix/store/zysck5p51fc77p1y442dyyfmys7vgacl-harfbuzz-icu-1.4.8-dev
  /nix/store/zzh3p887wgw733d6wzkwhnv4r0kl3bqj-libX11-1.6.5
copying path '/nix/store/5l6b97jscljkvsq9y9amg71v5jfzddm4-gcc-wrapper-6.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dfk2q9571m9f8b0b13wfqn4bsf467a52-libxml2-2.9.7-py' from 'https://cache.nixos.org'...
copying path '/nix/store/h7qvzgvwv7m7l9gk4vbk0pl8wfmnbc0j-netpbm-10.77.02' from 'https://cache.nixos.org'...
copying path '/nix/store/fvlajbj3gqq181hhvfng11w5s9b0k99k-perl-Term-ReadLine-Gnu-1.31' from 'https://cache.nixos.org'...
copying path '/nix/store/6355kf6ibmwrabs0dgpzjhmvsg8agmgd-vde2-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/023b1kdqx9i2vifhmprdzppjcihdakqz-SDL-1.2.15' from 'https://cache.nixos.org'...
error: a 'x86_64-linux' is required to build '/nix/store/6545mpjhf3j7zyyhxdgfcnm0qavcyx11-append-initrd-secrets.drv', but I am a 'aarch64-linux'
```
