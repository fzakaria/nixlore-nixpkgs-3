From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Wed, 31 Oct 2018 13:33:59 +0000
Message-ID: <49158.c434688448@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434688448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=6f47cca0-c834-4bdf-a20b-0d8d56b17fa7)

Attempted: doh-proxy

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/lib  /nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin
patching script interpreter paths in /nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8
checking for references to /build in /nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-proxy'...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-stub'...
wrapping `/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8/bin/doh-client'...
/nix/store/yh4p1m0z3z1m4d5b3wv8npvf3hr8gw4v-doh-proxy-0.0.8
```
