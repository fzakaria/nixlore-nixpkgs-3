From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.16.1 -> 5.16.2
Date: Mon, 07 May 2018 10:33:36 +0000
Message-ID: <40102.c387025656@nixpkgs.nixlore.dev>
In-Reply-To: <40102@nixpkgs.nixlore.dev>
References: <40102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40102#issuecomment-387025656
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40102&attempt_id=5544fcc0-e0e0-4fb1-9f3f-d3f4618c609b)

Attempted: insomnia

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2
shrinking /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2/share/insomnia/insomnia
shrinking /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2/lib/libffmpeg.so
shrinking /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2/lib/libnode.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2/lib  /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2/bin
patching script interpreter paths in /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2
checking for references to /build in /nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2...
/nix/store/9jcvxvs1y2jycaq8n26zidh7y3shicp0-insomnia-5.16.2
```
