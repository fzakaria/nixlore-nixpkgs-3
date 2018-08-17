From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: get rid of launcher script, only use makeWrapper
Date: Fri, 17 Aug 2018 15:07:31 +0000
Message-ID: <45270.c413895756@nixpkgs.nixlore.dev>
In-Reply-To: <45270@nixpkgs.nixlore.dev>
References: <45270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45270#issuecomment-413895756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45270&attempt_id=036d1877-2cfb-4d6f-b4f5-11aa7c504aa9)

Attempted: jameica

Partial log (click to expand)
```
sub_jar_sign:

BUILD SUCCESSFUL
Total time: 5 seconds
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xbyi01gss0mkh7gykbs3qrizxxjgm2j-jameica-2.8.1-449/lib  /nix/store/9xbyi01gss0mkh7gykbs3qrizxxjgm2j-jameica-2.8.1-449/libexec  /nix/store/9xbyi01gss0mkh7gykbs3qrizxxjgm2j-jameica-2.8.1-449/bin
patching script interpreter paths in /nix/store/9xbyi01gss0mkh7gykbs3qrizxxjgm2j-jameica-2.8.1-449
/nix/store/9xbyi01gss0mkh7gykbs3qrizxxjgm2j-jameica-2.8.1-449
```
