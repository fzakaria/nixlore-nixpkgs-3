From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.21.1 -> 1.21.2
Date: Sun, 08 Jul 2018 11:30:37 +0000
Message-ID: <43213.c403281174@nixpkgs.nixlore.dev>
In-Reply-To: <43213@nixpkgs.nixlore.dev>
References: <43213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43213#issuecomment-403281174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43213&attempt_id=c94ba3bb-a71d-4afc-a0a3-7c8ba14778e3)

Attempted: mate.caja

Partial log (click to expand)
```
shrinking /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/bin/.caja-file-management-properties-wrapped
shrinking /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/bin/.caja-autorun-software-wrapped
shrinking /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/bin/.caja-connect-server-wrapped
shrinking /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/lib/libcaja-extension.so.1.4.0
gzipping man pages under /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/lib  /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2/bin
patching script interpreter paths in /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2
checking for references to /build in /nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2...
/nix/store/4z5jcxjif86ln7lmqvijlm0a8xqbk6v6-caja-1.21.2
```
