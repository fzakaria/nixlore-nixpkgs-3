From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.3.11 -> 2.3.12
Date: Thu, 09 Aug 2018 03:44:39 +0000
Message-ID: <44807.c411627401@nixpkgs.nixlore.dev>
In-Reply-To: <44807@nixpkgs.nixlore.dev>
References: <44807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44807#issuecomment-411627401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44807&attempt_id=019f6f1b-899c-4d9d-a817-bf1ae18de613)

Attempted: bear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12
shrinking /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12/lib/bear/libear.so
gzipping man pages under /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12/lib  /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12/bin
patching script interpreter paths in /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12
/nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7sbvn0wgv7hsnxpss1jba723kx5nz6d4-python-2.7.15/bin/python"
checking for references to /build in /nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12...
/nix/store/7p2f7yfmpnwi79gnlb0fha8dhfxir8b2-bear-2.3.12
```
