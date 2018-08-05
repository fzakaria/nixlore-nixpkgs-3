From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: use getaddrinfo() on Linux
Date: Sun, 05 Aug 2018 14:53:31 +0000
Message-ID: <44489.c410525461@nixpkgs.nixlore.dev>
In-Reply-To: <44489@nixpkgs.nixlore.dev>
References: <44489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44489#issuecomment-410525461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44489&attempt_id=7c82c328-1e99-4faa-938a-e39fe3bb0e42)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/doc to /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13
shrinking /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/sbin/haproxy
gzipping man pages under /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/sbin
patching script interpreter paths in /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13
checking for references to /build in /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13...
moving /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/sbin/* to /nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13/bin
/nix/store/qwd7hfrhcvqvjrcmb5gzxb5iiyrfsy57-haproxy-1.8.13
```
