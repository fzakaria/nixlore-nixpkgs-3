From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.17 -> 1.1.18
Date: Tue, 31 Oct 2017 22:00:50 +0000
Message-ID: <31057.r73337455@nixpkgs.nixlore.dev>
In-Reply-To: <31057@nixpkgs.nixlore.dev>
References: <31057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31057#pullrequestreview-73337455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For system: x86_64-linux

```
stripping (with flags -S) in /nix/store/f6b0micv8wyzxi0mx5v0khkrajgfc0k2-musl-1.1.18/lib  /nix/store/f6b0micv8wyzxi0mx5v0khkrajgfc0k2-musl-1.1.18/bin
patching script interpreter paths in /nix/store/f6b0micv8wyzxi0mx5v0khkrajgfc0k2-musl-1.1.18
/nix/store/f6b0micv8wyzxi0mx5v0khkrajgfc0k2-musl-1.1.18/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-musl-1.1.18.drv-0 in /nix/store/f6b0micv8wyzxi0mx5v0khkrajgfc0k2-musl-1.1.18...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/f6b0micv8wyzxi0mx5v0khkrajgfc0k2-musl-1.1.18
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
