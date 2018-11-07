From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:37:16 +0000
Message-ID: <49220.c436546077@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436546077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=c79ea9a8-1f2c-489b-9807-17efe9f6519b)

Attempted: libvirt

The following builds were skipped because they don't evaluate on aarch64-linux: vagrant-libvirt

Partial log (click to expand)
```
copying path '/nix/store/ar2v6h7wxqnag77ya4d3sqv092fsy45i-keyutils-1.5.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4j95cyiqs9zywsli44skccgrz39m4cnh-libevent-2.1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yq1zq3xjzbg3535zyqf8m82214v86qvr-libtirpc-1.1.4-dev' from 'https://cache.nixos.org'...
waiting for locks or build slots...
copying path '/nix/store/83fmf0h5yl5m12h88z7bsn7w48b3hh3y-libnsl-1.1.0' from 'https://cache.nixos.org'...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
copying path '/nix/store/kn3fm9nx5x7mmaw8asbx7p10y3p452sk-libnl-3.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6in814wpryr98nss19qjc0hj91fchl1y-perl5.28.0-XML-XPath-1.42' from 'https://cache.nixos.org'...
copying path '/nix/store/kgf2wqrj9s1ps1ha2cxbpq4sr2b94idc-tcp-wrappers-7.6.q-26' from 'https://cache.nixos.org'...
/nix/store/s4vjgi4qprqiragwmqm4arki2j28pz9z-libvirt-4.7.0
```
