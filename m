From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 8.1.0 -> 8.2.0
Date: Thu, 09 Aug 2018 03:30:32 +0000
Message-ID: <44799.c411625368@nixpkgs.nixlore.dev>
In-Reply-To: <44799@nixpkgs.nixlore.dev>
References: <44799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44799#issuecomment-411625368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44799&attempt_id=9167005f-6922-47ea-a65d-ab582f569d7c)

Attempted: avrgcc

Partial log (click to expand)
```
gzipping man pages under /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/bin  /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/libexec 
patching script interpreter paths in /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0
/nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/libexec/gcc/avr/8.2.0/install-tools/fixinc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/libexec/gcc/avr/8.2.0/install-tools/mkinstalldirs: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/libexec/gcc/avr/8.2.0/install-tools/mkheaders: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-avr-gcc-8.2.0.drv-0 in /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0...
moving /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/lib64/* to /nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0/lib
/nix/store/7cmikhzz4jj2bihp4kibrlsz6q77chkz-avr-gcc-8.2.0
```
