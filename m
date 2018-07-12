From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.8 -> 2.2.9
Date: Thu, 12 Jul 2018 20:24:36 +0000
Message-ID: <43431.c404639154@nixpkgs.nixlore.dev>
In-Reply-To: <43431@nixpkgs.nixlore.dev>
References: <43431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43431#issuecomment-404639154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43431&attempt_id=6c850b50-761b-474e-b71f-a354d18faa37)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/bin/gpg
shrinking /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/bin/gpgsm
gzipping man pages under /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/lib  /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/libexec  /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/bin  /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/sbin
patching script interpreter paths in /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9
/nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
/nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9...
moving /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/sbin/* to /nix/store/302bgm0xri8n5nmcvrj7xzy60faacx7g-gnupg-2.2.9/bin
```
