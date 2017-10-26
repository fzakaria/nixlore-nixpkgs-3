From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.3 -> 1.5
Date: Thu, 26 Oct 2017 13:07:56 +0000
Message-ID: <30817.r72184582@nixpkgs.nixlore.dev>
In-Reply-To: <30817@nixpkgs.nixlore.dev>
References: <30817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30817#pullrequestreview-72184582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
cp -f nnn.1 /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5
shrinking /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5/bin/nnn
gzipping man pages under /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5/share/man/
stripping (with flags -S) in /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5/bin
patching script interpreter paths in /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5
/nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5/bin/nlay: interpreter directive changed from "/bin/bash" to "/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-nnn-1.5.drv-0 in /nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5...
/nix/store/71nhixk6sbk5y4j6v0a0ycyg9viq71sg-nnn-1.5
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
