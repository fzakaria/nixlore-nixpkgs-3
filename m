From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proselint: 0.9.0 -> 0.10.0
Date: Wed, 01 Aug 2018 20:15:20 +0000
Message-ID: <44313.c409707259@nixpkgs.nixlore.dev>
In-Reply-To: <44313@nixpkgs.nixlore.dev>
References: <44313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44313#issuecomment-409707259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44313&attempt_id=a589351b-268f-448f-8755-5f52eb8f121a)

Attempted: proselint

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed proselint-0.10.0
/build/proselint-0.10.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v37f8xpzwn9gacdpmcdkcmyci3cshcsh-proselint-0.10.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v37f8xpzwn9gacdpmcdkcmyci3cshcsh-proselint-0.10.0/lib  /nix/store/v37f8xpzwn9gacdpmcdkcmyci3cshcsh-proselint-0.10.0/bin
patching script interpreter paths in /nix/store/v37f8xpzwn9gacdpmcdkcmyci3cshcsh-proselint-0.10.0
checking for references to /build in /nix/store/v37f8xpzwn9gacdpmcdkcmyci3cshcsh-proselint-0.10.0...
wrapping `/nix/store/v37f8xpzwn9gacdpmcdkcmyci3cshcsh-proselint-0.10.0/bin/proselint'...
```
