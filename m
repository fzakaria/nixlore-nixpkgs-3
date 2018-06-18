From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: fix nautilus extension breaking nautilus
Date: Mon, 18 Jun 2018 20:18:36 +0000
Message-ID: <42177.c398181970@nixpkgs.nixlore.dev>
In-Reply-To: <42177@nixpkgs.nixlore.dev>
References: <42177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42177#issuecomment-398181970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42177&attempt_id=810785c2-4bdd-4f94-b8fe-1cedb9d4068b)

Attempted: deja-dup

Partial log (click to expand)
```
shrinking /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/lib/nautilus/extensions-3.0/libdeja-dup.so
shrinking /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/libexec/deja-dup/tools/.libduplicity.so-wrapped
shrinking /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/libexec/deja-dup/.deja-dup-monitor-wrapped
shrinking /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/bin/.deja-dup-wrapped
gzipping man pages under /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/lib  /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/libexec  /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/bin
patching script interpreter paths in /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0
/nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0/libexec/deja-dup/.duplicity-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/np144wj6z7xkldmy1k9d7ja0zs9293vg-deja-dup-38.0...
```
