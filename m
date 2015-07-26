From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Sun, 26 Jul 2015 19:41:57 +0000
Message-ID: <9003.c125032129@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125032129
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've deleted some files but the error remains:

```
rm ./ubuntu12_32/steam-runtime/i386/lib/i386-linux-gnu/libgcc_s.so.1 \
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6.0.18 \
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libstdc++.so.6 \
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libxcb.so.1 \
./ubuntu12_32/steam-runtime/i386/usr/lib/i386-linux-gnu/libxcb.so.1.1.0
```

@hrdinka It's the open source radeon driver (e.g. not AMDs proprietary fglrx/catalyst) so the source is available.
