From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.12 -> 0.23.13
Date: Fri, 17 Aug 2018 03:25:30 +0000
Message-ID: <45174.c413747084@nixpkgs.nixlore.dev>
In-Reply-To: <45174@nixpkgs.nixlore.dev>
References: <45174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45174#issuecomment-413747084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45174&attempt_id=f2d3791f-64a2-476d-9f13-9cb4ba8fc943)

Attempted: p11-kit

Partial log (click to expand)
```
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
Warning: Transient problem: HTTP error Will retry in 4 seconds. 1 retries
Warning: left.
100   125    0   125    0     0   1373      0 --:--:-- --:--:-- --:--:--  1388
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 502 Bad Gateway
error: cannot download source from any mirror
builder for '/nix/store/3k9y1w5r6q2bjd3ljfjjcfk6dnzlia5z-source.drv' failed with exit code 1
cannot build derivation '/nix/store/d19hcxxfkvxhb74cawn0liljn7qznv6v-p11-kit-0.23.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d19hcxxfkvxhb74cawn0liljn7qznv6v-p11-kit-0.23.13.drv' failed
```
