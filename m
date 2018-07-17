From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.1 -> 5.3.2
Date: Tue, 17 Jul 2018 02:49:00 +0000
Message-ID: <43649.c405442634@nixpkgs.nixlore.dev>
In-Reply-To: <43649@nixpkgs.nixlore.dev>
References: <43649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43649#issuecomment-405442634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43649&attempt_id=ef8194f2-ba19-496a-81ce-9f63e7f14ab5)

Attempted: whois

Partial log (click to expand)
```
install -m 0644 whois.conf.5 /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2/share/man/man5/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2
shrinking /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2/bin/whois
gzipping man pages under /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2/bin
patching script interpreter paths in /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2
checking for references to /build in /nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2...
/nix/store/n4rfjwq2plgqdwv7znfyb92hp7v3b7v7-whois-5.3.2
```
