From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: default to subversion_1_10
Date: Thu, 09 Aug 2018 03:13:40 +0000
Message-ID: <44800.c411622877@nixpkgs.nixlore.dev>
In-Reply-To: <44800@nixpkgs.nixlore.dev>
References: <44800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44800#issuecomment-411622877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44800&attempt_id=40078f01-9093-4111-9dd2-ad6a82449909)

Attempted: subversion

Partial log (click to expand)
```
Patching '/nix/store/q1k54ky6jn1p318ddclg5jz7xf8n5hg0-subversion-1.10.2-dev/share/pkgconfig/libsvn_wc.pc' includedir to output /nix/store/q1k54ky6jn1p318ddclg5jz7xf8n5hg0-subversion-1.10.2-dev
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yqx59zdgm83g64n452x5sf08xlsgzgd-subversion-1.10.2/lib  /nix/store/8yqx59zdgm83g64n452x5sf08xlsgzgd-subversion-1.10.2/bin
patching script interpreter paths in /nix/store/8yqx59zdgm83g64n452x5sf08xlsgzgd-subversion-1.10.2
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/q1k54ky6jn1p318ddclg5jz7xf8n5hg0-subversion-1.10.2-dev
gzipping man pages under /nix/store/3k7i5nly37xhv254321hj72w76rc12bs-subversion-1.10.2-man/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3k7i5nly37xhv254321hj72w76rc12bs-subversion-1.10.2-man
/nix/store/8yqx59zdgm83g64n452x5sf08xlsgzgd-subversion-1.10.2
```
