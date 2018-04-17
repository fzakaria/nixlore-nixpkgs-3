From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Tue, 17 Apr 2018 02:26:42 +0000
Message-ID: <38826.c381810680@nixpkgs.nixlore.dev>
In-Reply-To: <38826@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#issuecomment-381810680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38826&attempt_id=a0a4f284-6e6b-4823-a8ef-6ffb0d3c3c6f)

Attempted: symbiyosys, yosys

Partial log (click to expand)
```
  /nix/store/fg6asqlsnc0wnv9fj6zp29w9aadbm6ir-libffi-3.2.1-dev
  /nix/store/giabbzm4axssp5na7idb1bs4my3zzbf5-symbiyosys-2018.03.21
  /nix/store/pngdvgswl82dgfh4pk4rnjg0ihzllhzs-yosys-2018.03.21
copying path '/nix/store/fg6asqlsnc0wnv9fj6zp29w9aadbm6ir-libffi-3.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b7hyq78gna2lj3p44pfwmvimhaj1cwkb-tcl-8.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/pngdvgswl82dgfh4pk4rnjg0ihzllhzs-yosys-2018.03.21' from 'https://cache.nixos.org'...
copying path '/nix/store/giabbzm4axssp5na7idb1bs4my3zzbf5-symbiyosys-2018.03.21' from 'https://cache.nixos.org'...
/nix/store/giabbzm4axssp5na7idb1bs4my3zzbf5-symbiyosys-2018.03.21
/nix/store/pngdvgswl82dgfh4pk4rnjg0ihzllhzs-yosys-2018.03.21
```
