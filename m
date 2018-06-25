From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 19:48:37 +0000
Message-ID: <42060.c400073132@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400073132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=71859b9c-6263-4f56-814d-0bc9c3d300a5)

Attempted: gcc-arm-embedded

Partial log (click to expand)
```
these paths will be fetched (64.80 MiB download, 455.23 MiB unpacked):
  /nix/store/537ksl4zn2q1ybn1bdidq9kaxzf95lnh-ncurses-6.1-abi5-compat
  /nix/store/bl2rcqq49gjzk2im4zhjz7j9m9whnvp5-gcc-arm-embedded-6-2017-q2-update
copying path '/nix/store/537ksl4zn2q1ybn1bdidq9kaxzf95lnh-ncurses-6.1-abi5-compat' from 'https://cache.nixos.org'...
copying path '/nix/store/bl2rcqq49gjzk2im4zhjz7j9m9whnvp5-gcc-arm-embedded-6-2017-q2-update' from 'https://cache.nixos.org'...
/nix/store/bl2rcqq49gjzk2im4zhjz7j9m9whnvp5-gcc-arm-embedded-6-2017-q2-update
```
