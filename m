From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Tue, 20 Feb 2018 19:00:17 +0000
Message-ID: <33996.c367082189@nixpkgs.nixlore.dev>
In-Reply-To: <33996@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#issuecomment-367082189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33996&attempt_id=5cd8c14d-7544-491e-b1e4-0b540abd8bbf)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16/man to /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16
shrinking /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16/bin/acme-client
gzipping man pages under /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16/bin
patching script interpreter paths in /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16
checking for references to /build in /nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16...
/nix/store/35lg80sfbhkqvfqyyfnz9pwvdwbbvgp4-acme-client-0.1.16
```
