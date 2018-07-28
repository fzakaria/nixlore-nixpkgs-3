From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 09:05:32 +0000
Message-ID: <44137.c408593962@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408593962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=70578930-6126-4a46-ad69-329e51517221)

Attempted: julia_05, gitAndTools.grv, blsd, expect, julia, time

The following builds were skipped because they don't evaluate on x86_64-darwin: (I, to, out...)

Partial log (click to expand)
```

Cannot nix-instantiate `out...)' because:
[31;1merror:[0m attribute 'out' in selection path 'out...)' not found

/nix/store/8aafbvq28b4599zgv824ny6f2gfsd5k4-julia-0.5.2
/nix/store/y832xkbk13jrvc97vw65rk6jfrl64g4h-grv-0.2.0-bin
/nix/store/hvnx5lfb64zgrjjrqpwx9zl01k51s4yy-blsd-2017-07-27-bin
/nix/store/x8qc15psx2kbzg8bnb2sddkcs5ydwl0j-expect-5.45.4
/nix/store/n1lnsl0wm3qpx6hlk6791i8fx28af4b3-julia-0.6.4
/nix/store/9kbfhqb73hnnxy3yp70dr7rjcmghm083-time-1.9
```
