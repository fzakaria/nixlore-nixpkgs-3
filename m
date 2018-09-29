From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: Fix build
Date: Sat, 29 Sep 2018 12:19:07 +0000
Message-ID: <47520.c425640686@nixpkgs.nixlore.dev>
In-Reply-To: <47520@nixpkgs.nixlore.dev>
References: <47520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47520#issuecomment-425640686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47520&attempt_id=89b151eb-66b1-4434-87cb-64b489142cc2)

Attempted: wireguard-tools

Partial log (click to expand)
```
these paths will be fetched (1.71 MiB download, 3.94 MiB unpacked):
  /nix/store/cf3b25aqgv8xkr838rqfhglpxmvwai0b-wireguard-go-0.0.20180613-bin
  /nix/store/jfckm5j12yglww2kbh1zv1xzb12is2kb-wireguard-tools-0.0.20180918
copying path '/nix/store/cf3b25aqgv8xkr838rqfhglpxmvwai0b-wireguard-go-0.0.20180613-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jfckm5j12yglww2kbh1zv1xzb12is2kb-wireguard-tools-0.0.20180918' from 'https://cache.nixos.org'...
/nix/store/jfckm5j12yglww2kbh1zv1xzb12is2kb-wireguard-tools-0.0.20180918
```
