From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accountsservice: 0.6.50 -> 0.6.54
Date: Tue, 09 Oct 2018 19:59:05 +0000
Message-ID: <48112.c428330030@nixpkgs.nixlore.dev>
In-Reply-To: <48112@nixpkgs.nixlore.dev>
References: <48112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48112#issuecomment-428330030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48112&attempt_id=fba8c557-df4b-4aa9-b241-92be517ad4a6)

Attempted: accountsservice

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54
shrinking /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54/lib/libaccountsservice.so.0.0.0
shrinking /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54/libexec/.accounts-daemon-wrapped
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54/lib  /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54/libexec
patching script interpreter paths in /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54
checking for references to /build in /nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54...
/nix/store/9xq3aildxvw31mdycfm0yjxnx6k5bmzr-accountsservice-0.6.54
```
