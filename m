From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial cross-compilation support for RISC-V
Date: Sun, 18 Feb 2018 05:25:08 +0000
Message-ID: <35092.c366493624@nixpkgs.nixlore.dev>
In-Reply-To: <35092@nixpkgs.nixlore.dev>
References: <35092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35092#issuecomment-366493624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35092&attempt_id=d67782cf-583f-44b9-a0e9-92f77591861c)

Partial log (click to expand)
```
these paths will be fetched (0.16 MiB download, 0.52 MiB unpacked):
  /nix/store/dj1ny4kh403akxl562yd14mgfl57fi9c-pcre-8.41
  /nix/store/xlg0qpv6ma7gv7r25yrjih1kknyprw7q-pcre-8.41-bin
copying path '/nix/store/dj1ny4kh403akxl562yd14mgfl57fi9c-pcre-8.41' from 'https://cache.nixos.org'...
copying path '/nix/store/xlg0qpv6ma7gv7r25yrjih1kknyprw7q-pcre-8.41-bin' from 'https://cache.nixos.org'...
/nix/store/xlg0qpv6ma7gv7r25yrjih1kknyprw7q-pcre-8.41-bin
```
