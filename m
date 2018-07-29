From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.5 -> 2.14.9
Date: Sun, 29 Jul 2018 08:08:19 +0000
Message-ID: <44189.c408659749@nixpkgs.nixlore.dev>
In-Reply-To: <44189@nixpkgs.nixlore.dev>
References: <44189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44189#issuecomment-408659749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44189&attempt_id=275e4ee9-0efe-421d-94de-f2cca3bff5b9)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9/lib  /nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9/bin
patching script interpreter paths in /nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9
checking for references to /build in /nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9...
wrapping `/nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9/bin/flexget'...
wrapping `/nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9/bin/flexget-headless'...
/nix/store/jwpbp5qvs1ljbpsi1gqlfgg3xg7y53kk-FlexGet-2.14.9
```
