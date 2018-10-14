From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.10 -> 1.5.11
Date: Sun, 14 Oct 2018 13:00:44 +0000
Message-ID: <48400.c429624613@nixpkgs.nixlore.dev>
In-Reply-To: <48400@nixpkgs.nixlore.dev>
References: <48400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48400#issuecomment-429624613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48400&attempt_id=2a9e7178-213f-4c12-82d7-8a536e46a586)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/9qpi27nfcv411fs5nhvzhpz5irpx3j5b-coreutils-8.30/bin/install -c -m 644 protocol_binary.h '/nix/store/apfzm4ly6xglhbli73abvs53qd6zicaf-memcached-1.5.11/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.11.drv-0/memcached-1.5.11'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.11.drv-0/memcached-1.5.11'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.11.drv-0/memcached-1.5.11'
post-installation fixup
gzipping man pages under /nix/store/apfzm4ly6xglhbli73abvs53qd6zicaf-memcached-1.5.11/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/apfzm4ly6xglhbli73abvs53qd6zicaf-memcached-1.5.11/bin
patching script interpreter paths in /nix/store/apfzm4ly6xglhbli73abvs53qd6zicaf-memcached-1.5.11
/nix/store/apfzm4ly6xglhbli73abvs53qd6zicaf-memcached-1.5.11
```
