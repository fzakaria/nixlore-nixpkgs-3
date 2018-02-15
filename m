From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] irssi 1.0.7
Date: Thu, 15 Feb 2018 20:30:04 +0000
Message-ID: <35019.c366051972@nixpkgs.nixlore.dev>
In-Reply-To: <35019@nixpkgs.nixlore.dev>
References: <35019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35019#issuecomment-366051972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35019&attempt_id=bb10c8d4-4bda-44fe-b8c4-0f6091f051a9)

Partial log (click to expand)
```
 /nix/store/g5h8sqappi0vbznhrply6cll5gbwk2yq-coreutils-8.28/bin/install -c -m 644 default.theme colorless.theme '/nix/store/jqxkq049gi0rpncgdms9pdp52d127mff-irssi-1.0.7/share/irssi/themes'
make[3]: Leaving directory '/private/tmp/nix-build-irssi-1.0.7.drv-0/irssi-1.0.7'
make[2]: Leaving directory '/private/tmp/nix-build-irssi-1.0.7.drv-0/irssi-1.0.7'
make[1]: Leaving directory '/private/tmp/nix-build-irssi-1.0.7.drv-0/irssi-1.0.7'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/jqxkq049gi0rpncgdms9pdp52d127mff-irssi-1.0.7/share/man/
stripping (with flags -S) in /nix/store/jqxkq049gi0rpncgdms9pdp52d127mff-irssi-1.0.7/lib  /nix/store/jqxkq049gi0rpncgdms9pdp52d127mff-irssi-1.0.7/bin
patching script interpreter paths in /nix/store/jqxkq049gi0rpncgdms9pdp52d127mff-irssi-1.0.7
/nix/store/jqxkq049gi0rpncgdms9pdp52d127mff-irssi-1.0.7
```
