From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 11:09:32 +0000
Message-ID: <42324.c399065549@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399065549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=3abd50d9-613e-4bf4-bf86-1fd59b00d862)

Attempted: pcsclite

The following builds were skipped because they don't evaluate on x86_64-darwin: libselinux, libsepol, volume_key

Partial log (click to expand)
```
/nix/store/9wmy920dgjk4ajja03pcz32xzzn7ckf4-pcsclite-1.8.23/lib/libpcscspy.0.dylib: fixing dylib
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2wa44x6slz9shnvwz7dnxnicwsn6lcw-pcsclite-1.8.23-dev/lib  /nix/store/w2wa44x6slz9shnvwz7dnxnicwsn6lcw-pcsclite-1.8.23-dev/bin
patching script interpreter paths in /nix/store/w2wa44x6slz9shnvwz7dnxnicwsn6lcw-pcsclite-1.8.23-dev
/nix/store/w2wa44x6slz9shnvwz7dnxnicwsn6lcw-pcsclite-1.8.23-dev/bin/pcsc-spy: interpreter directive changed from " /usr/bin/python" to "/nix/store/mcdhm28xci86jq0saj0qnq5k06hd7av1-python-2.7.15/bin/python"
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/70rx1sydx10dz5ln3f44xpyxvc3b6kxw-pcsclite-1.8.23-doc
gzipping man pages under /nix/store/l6i7hbkrnl2l1al4yg7sgxrqvwilfz7h-pcsclite-1.8.23-man/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/l6i7hbkrnl2l1al4yg7sgxrqvwilfz7h-pcsclite-1.8.23-man
```
