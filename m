From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allegro: fix v4.4.2 src URL
Date: Fri, 12 Oct 2018 20:30:34 +0000
Message-ID: <48287.c429453449@nixpkgs.nixlore.dev>
In-Reply-To: <48287@nixpkgs.nixlore.dev>
References: <48287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48287#issuecomment-429453449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48287&attempt_id=0077e23f-e200-4287-a2b9-a3c908b931c3)

Attempted: allegro

Partial log (click to expand)
```
these paths will be fetched (1.11 MiB download, 5.79 MiB unpacked):
  /nix/store/1yi1gxh6xn0c24x4gg1v59cmflz6s3w4-libXpm-3.5.12
  /nix/store/7nkf82xqypv281xqshcslb99282r1xyb-libXxf86dga-1.1.4
  /nix/store/8qfs11jjfg9139ci50bd6mlmqjrcjsrs-xf86dgaproto-2.1
  /nix/store/m4bhbj70xicxbniqvn6sjyf41psmklvx-allegro-4.4.2
copying path '/nix/store/8qfs11jjfg9139ci50bd6mlmqjrcjsrs-xf86dgaproto-2.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/1yi1gxh6xn0c24x4gg1v59cmflz6s3w4-libXpm-3.5.12' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/7nkf82xqypv281xqshcslb99282r1xyb-libXxf86dga-1.1.4' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/m4bhbj70xicxbniqvn6sjyf41psmklvx-allegro-4.4.2' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/m4bhbj70xicxbniqvn6sjyf41psmklvx-allegro-4.4.2
```
