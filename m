From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Thu, 11 Oct 2018 13:37:49 +0000
Message-ID: <47631.c428958394@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-428958394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47631&attempt_id=e1beb4cc-e0be-4aa4-9c3c-89a1ad536164)

Attempted: cozy

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3/bin/cozy
Wrapping program /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3/bin/com.github.geigi.cozy
shrinking RPATHs of ELF executables and libraries in /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3/lib  /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3/bin
patching script interpreter paths in /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3
checking for references to /build in /nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3...
wrapping `/nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3/bin/.com.github.geigi.cozy-wrapped'...
/nix/store/9qfnpqc6sw229bcsvrv28yiqskj118r9-cozy-0.6.3
```
