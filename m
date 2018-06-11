From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.22.6 -> 0.23.0
Date: Mon, 11 Jun 2018 13:08:57 +0000
Message-ID: <41833.c396237261@nixpkgs.nixlore.dev>
In-Reply-To: <41833@nixpkgs.nixlore.dev>
References: <41833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41833#issuecomment-396237261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41833&attempt_id=3b4435c6-f798-45a6-b987-ffd0ebd95b0a)

Attempted: ponyc

The following builds were skipped because they don't evaluate on x86_64-linux: ponyc-stable

Partial log (click to expand)
```
 Descriptors
Writing examples/yield/yield.o
Linking examples/yield/yield
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/08xl05w4b3svvw6k6xhvk4nxxc69q4rz-ponyc-0.23.0
shrinking /nix/store/08xl05w4b3svvw6k6xhvk4nxxc69q4rz-ponyc-0.23.0/lib/pony/0.23.0/bin/ponyc
patching script interpreter paths in /nix/store/08xl05w4b3svvw6k6xhvk4nxxc69q4rz-ponyc-0.23.0
checking for references to /build in /nix/store/08xl05w4b3svvw6k6xhvk4nxxc69q4rz-ponyc-0.23.0...
/nix/store/08xl05w4b3svvw6k6xhvk4nxxc69q4rz-ponyc-0.23.0
```
