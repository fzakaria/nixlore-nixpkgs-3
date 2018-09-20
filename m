From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxcvbn-c: 2.3 -> 2.4
Date: Thu, 20 Sep 2018 05:12:47 +0000
Message-ID: <46925.c423042394@nixpkgs.nixlore.dev>
In-Reply-To: <46925@nixpkgs.nixlore.dev>
References: <46925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46925#issuecomment-423042394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46925&attempt_id=e164301d-d59b-4fa2-bf5c-706999501567)

Attempted: zxcvbn-c

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4
shrinking /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4/lib/libzxcvbn.so.0
shrinking /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4/lib/libzxcvbn.so
shrinking /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4/lib/libzxcvbn.so.0.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4/lib
patching script interpreter paths in /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4
checking for references to /build in /nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4...
/nix/store/cka6m7b5spn6w14fj98g2aaj4p2zbmnw-zxcvbn-c-2.4
```
