From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.5 -> 0.6
Date: Sat, 22 Sep 2018 19:58:56 +0000
Message-ID: <47156.c423769314@nixpkgs.nixlore.dev>
In-Reply-To: <47156@nixpkgs.nixlore.dev>
References: <47156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47156#issuecomment-423769314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47156&attempt_id=aafbee23-4ec8-491a-b9fb-ef14ae77e481)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/lib/prosody/util/ringbuffer.so
shrinking /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/lib/prosody/util/table.so
gzipping man pages under /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/lib  /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/bin
patching script interpreter paths in /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2
/nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/3j8s75zamc7sicpawszdk6i5ljwl41s2-lua-5.2.4/bin/lua"
/nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/3j8s75zamc7sicpawszdk6i5ljwl41s2-lua-5.2.4/bin/lua"
checking for references to /build in /nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2...
/nix/store/2sgb4y77j6z43ghznsqfji1jmrqznz3h-prosody-0.10.2
```
