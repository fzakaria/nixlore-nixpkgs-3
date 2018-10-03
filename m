From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_pigeonhole: 0.5.2 -> 0.5.3
Date: Wed, 03 Oct 2018 21:56:30 +0000
Message-ID: <47820.c426817446@nixpkgs.nixlore.dev>
In-Reply-To: <47820@nixpkgs.nixlore.dev>
References: <47820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47820#issuecomment-426817446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47820&attempt_id=f83fc089-39ed-4f26-8900-d86e0b58778b)

Attempted: dovecot_pigeonhole

Partial log (click to expand)
```
shrinking /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/lib/dovecot/sieve/lib90_sieve_imapsieve_plugin.so
shrinking /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/lib/dovecot/sieve/lib90_sieve_extprograms_plugin.so
shrinking /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/lib/dovecot/lib90_sieve_plugin.so
shrinking /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/lib/dovecot/doveadm/lib10_doveadm_sieve_plugin.so
shrinking /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/lib/dovecot-2.3-pigeonhole/libdovecot-sieve.so.0.0.0
gzipping man pages under /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/lib  /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/libexec  /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3/bin
patching script interpreter paths in /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3
checking for references to /build in /nix/store/dw14qf4s19bp3af56n0g5sm5gnbm9vw4-dovecot-pigeonhole-0.5.3...
```
