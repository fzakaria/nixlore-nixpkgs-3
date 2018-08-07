From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: add x11Support for darwin
Date: Tue, 07 Aug 2018 18:01:14 +0000
Message-ID: <44630.c411147427@nixpkgs.nixlore.dev>
In-Reply-To: <44630@nixpkgs.nixlore.dev>
References: <44630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44630#issuecomment-411147427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44630&attempt_id=9503f3bb-e696-47de-9022-85fd54e10cd8)

Attempted: at-spi2-atk, at-spi2-core, gtk3

Partial log (click to expand)
```
  /nix/store/9s7zm3x5gfz5141i714pgpkzlbg9yg5k-at-spi2-atk-2.26.2
  /nix/store/f4myj2j6j6lyjsgqymnnb8z7yh7zzw43-gtk+3-3.22.30
  /nix/store/nx5krv0r0hb83yhxdn3l2kfiazl7cmi1-at-spi2-core-2.28.0
copying path '/nix/store/nx5krv0r0hb83yhxdn3l2kfiazl7cmi1-at-spi2-core-2.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1wvpi975fywyxmn7m1gjhzq36l2xb0xp-epoxy-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9s7zm3x5gfz5141i714pgpkzlbg9yg5k-at-spi2-atk-2.26.2' from 'https://cache.nixos.org'...
copying path '/nix/store/f4myj2j6j6lyjsgqymnnb8z7yh7zzw43-gtk+3-3.22.30' from 'https://cache.nixos.org'...
/nix/store/9s7zm3x5gfz5141i714pgpkzlbg9yg5k-at-spi2-atk-2.26.2
/nix/store/nx5krv0r0hb83yhxdn3l2kfiazl7cmi1-at-spi2-core-2.28.0
/nix/store/f4myj2j6j6lyjsgqymnnb8z7yh7zzw43-gtk+3-3.22.30
```
