From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 09:05:11 +0000
Message-ID: <44137.c408593943@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408593943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=1b249343-7a31-420f-8b5e-39e36bf845e4)

Attempted: julia_05, gitAndTools.grv, blsd, expect, julia, time

The following builds were skipped because they don't evaluate on x86_64-darwin: (I, to, out...)

Partial log (click to expand)
```
find: '/nix/store/wz30784li5ys6sbamkc0y5mdpxvzib2a-grv-0.2.0': No such file or directory
find: '/nix/store/wz30784li5ys6sbamkc0y5mdpxvzib2a-grv-0.2.0': No such file or directory
find: '/nix/store/wz30784li5ys6sbamkc0y5mdpxvzib2a-grv-0.2.0': No such file or directory
find: '/nix/store/wz30784li5ys6sbamkc0y5mdpxvzib2a-grv-0.2.0': No such file or directory
/nix/store/8aafbvq28b4599zgv824ny6f2gfsd5k4-julia-0.5.2
/nix/store/y832xkbk13jrvc97vw65rk6jfrl64g4h-grv-0.2.0-bin
/nix/store/hvnx5lfb64zgrjjrqpwx9zl01k51s4yy-blsd-2017-07-27-bin
/nix/store/x8qc15psx2kbzg8bnb2sddkcs5ydwl0j-expect-5.45.4
/nix/store/n1lnsl0wm3qpx6hlk6791i8fx28af4b3-julia-0.6.4
/nix/store/9kbfhqb73hnnxy3yp70dr7rjcmghm083-time-1.9
```
