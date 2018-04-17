From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: 3.7.2 -> 3.7.3
Date: Tue, 17 Apr 2018 12:40:44 +0000
Message-ID: <39065.c381977781@nixpkgs.nixlore.dev>
In-Reply-To: <39065@nixpkgs.nixlore.dev>
References: <39065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39065#issuecomment-381977781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39065&attempt_id=8666f41d-57ec-4f4f-b6f5-5aec9995a1f7)

Attempted: edbrowse

Partial log (click to expand)
```
install -Dm755 edbrowse /nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3/bin/edbrowse
make: Leaving directory '/build/source/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3
shrinking /nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3/bin/edbrowse
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3/bin
patching script interpreter paths in /nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3
checking for references to /build in /nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3...
/nix/store/kgaaffvwpjslwaczifzhaq7k62xnlj63-edbrowse-3.7.3
```
