From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lr: 0.4 -> 1.1
Date: Sat, 11 Nov 2017 01:03:20 +0000
Message-ID: <31505.r75916480@nixpkgs.nixlore.dev>
In-Reply-To: <31505@nixpkgs.nixlore.dev>
References: <31505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31505#pullrequestreview-75916480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
install -m0644 lr.1 /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1/share/man/man1
install -m0644 _lr /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1
shrinking /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1/bin/lr
gzipping man pages under /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1/share/man/
stripping (with flags -S) in /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1/bin 
patching script interpreter paths in /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1
checking for references to /tmp/nix-build-lr-1.1.drv-0 in /nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1...
/nix/store/1zz8zk5s7h3xizbcwvja0y6k2vji3xlv-lr-1.1
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
