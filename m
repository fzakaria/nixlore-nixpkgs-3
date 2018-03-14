From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 3.26.0 -> 3.28.0
Date: Wed, 14 Mar 2018 09:55:41 +0000
Message-ID: <36975.c372964675@nixpkgs.nixlore.dev>
In-Reply-To: <36975@nixpkgs.nixlore.dev>
References: <36975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36975#issuecomment-372964675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36975&attempt_id=4775d314-4e74-4c88-a19d-384fafa2b2a9)

Attempted: evince

Partial log (click to expand)
```
shrinking /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/lib/evince/4/backends/libtiffdocument.so
shrinking /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/lib/evince/4/backends/libpsdocument.so
shrinking /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/lib/evince/4/backends/libdjvudocument.so
shrinking /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/lib/evince/4/backends/libpdfdocument.so
shrinking /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/lib/libevview3.so.3.0.0
gzipping man pages under /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/lib  /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/libexec  /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0/bin 
patching script interpreter paths in /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0
checking for references to /tmp/nix-build-evince-3.28.0.drv-0 in /nix/store/xa8kjq7jlp5dy53nfd91lmiw7liwg5vw-evince-3.28.0...
```
