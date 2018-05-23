From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 06:22:37 +0000
Message-ID: <40967.c391233789@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391233789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=b3538d8f-1867-4305-8151-eabd731a70ba)

Attempted: openssh

Partial log (click to expand)
```
shrinking /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/libexec/ssh-keysign
shrinking /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/libexec/sftp-server
shrinking /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/libexec/ssh-pkcs11-helper
gzipping man pages under /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/libexec  /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/bin
patching script interpreter paths in /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1
/nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1...
/nix/store/siw9m8asy7ppl58b9ymff90fpy3hxqw5-openssh-7.7p1
```
