From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbv: init at 1.0b
Date: Mon, 08 Oct 2018 09:32:15 +0000
Message-ID: <48037.c427772540@nixpkgs.nixlore.dev>
In-Reply-To: <48037@nixpkgs.nixlore.dev>
References: <48037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48037#issuecomment-427772540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48037&attempt_id=dc3b7f7e-471d-46fd-97a1-f99b1aa94eb2)

Attempted: fbv

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b/man to /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b
shrinking /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b/bin/fbv
gzipping man pages under /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b/bin
patching script interpreter paths in /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b
checking for references to /build in /nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b...
/nix/store/7vr8pfxdrg3v383dbmqgcmxgidccal6p-fbv-1.0b
```
