From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inboxer: 1.1.2 -> 1.1.4
Date: Fri, 07 Sep 2018 02:20:42 +0000
Message-ID: <46262.c419299468@nixpkgs.nixlore.dev>
In-Reply-To: <46262@nixpkgs.nixlore.dev>
References: <46262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46262#issuecomment-419299468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46262&attempt_id=f4a0ee8e-78d6-4f35-9de2-c012165bc776)

Attempted: inboxer

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4/bin
patching script interpreter paths in /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4
shrinking /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4/opt/Inboxer/libffmpeg.so
shrinking /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4/opt/Inboxer/libnode.so
shrinking /nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4/opt/Inboxer/.inboxer-wrapped
/nix/store/njnbspg466nfp8xpbnx6ikplq89a07a5-inboxer-1.1.4
```
