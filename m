From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.8 -> 1.6.9
Date: Wed, 08 Aug 2018 18:53:18 +0000
Message-ID: <44731.c411513793@nixpkgs.nixlore.dev>
In-Reply-To: <44731@nixpkgs.nixlore.dev>
References: <44731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44731#issuecomment-411513793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44731&attempt_id=8ee6bdf3-a40c-418f-986c-cf12314e12d7)

Attempted: openfst

Partial log (click to expand)
```
shrinking /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/bin/fstcompose
shrinking /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/bin/fstdifference
shrinking /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/bin/fstrelabel
shrinking /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/lib/libfstscript.so.13.0.0
shrinking /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/lib/libfst.so.13.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/lib  /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9/bin
patching script interpreter paths in /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9
checking for references to /build in /nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9...
/nix/store/98ihn9vc839zgdwv4wzdxi3hz4vvsxjv-openfst-1.6.9
```
