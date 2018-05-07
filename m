From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.11.2 -> 1.11.3
Date: Mon, 07 May 2018 11:04:09 +0000
Message-ID: <40106.c387031696@nixpkgs.nixlore.dev>
In-Reply-To: <40106@nixpkgs.nixlore.dev>
References: <40106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40106#issuecomment-387031696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40106&attempt_id=ea4f7364-1f8a-4086-9bc7-42d2664cbb0c)

Attempted: fswatch

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3/share/man/man7'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 man/fswatch.7 '/nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3/share/man/man7'
make[2]: Leaving directory '/private/tmp/nix-build-fswatch-1.11.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-fswatch-1.11.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3/lib  /nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3/bin
patching script interpreter paths in /nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3
/nix/store/s4wzbfzk02jg0ar8jms1sjfbxkqc0wwg-fswatch-1.11.3
```
