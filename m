From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.1.1 -> 2.1.2
Date: Wed, 03 Oct 2018 17:54:25 +0000
Message-ID: <47786.c426733951@nixpkgs.nixlore.dev>
In-Reply-To: <47786@nixpkgs.nixlore.dev>
References: <47786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47786#issuecomment-426733951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47786&attempt_id=221cc5d2-5ba3-4868-8e53-f3dbd22496b5)

Attempted: ibus-engines.typing-booster-unwrapped

Partial log (click to expand)
```
Wrapping program /nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2/libexec/ibus-setup-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2/libexec  /nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2/bin
patching script interpreter paths in /nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2
/nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2...
/nix/store/a4676bpf056lk1ryvl67dq5zarjahvik-ibus-typing-booster-2.1.2
```
