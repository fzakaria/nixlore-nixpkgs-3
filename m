From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Sun, 19 Aug 2018 18:28:48 +0000
Message-ID: <45015.c414146059@nixpkgs.nixlore.dev>
In-Reply-To: <45015@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#issuecomment-414146059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45015&attempt_id=e4ab4daa-705b-4282-8368-0a5301e2fb0c)

Attempted: linbox

Partial log (click to expand)
```
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/mkdir -p '/nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2/lib/pkgconfig'
 /nix/store/vc4q7zqpxx15ckxshdxikf7c6vq57c5k-coreutils-8.29/bin/install -c -m 644 linbox.pc '/nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-linbox-1.5.2.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-linbox-1.5.2.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2/lib  /nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2/bin
patching script interpreter paths in /nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2
/nix/store/1cvivvn9sskw5jn4wi9ksr84bkyqsh0z-linbox-1.5.2/bin/linbox-config: interpreter directive changed from " /bin/bash" to "/nix/store/avxlkpsr36xpnsy0byq2c4vxk6sw157a-bash-4.4-p23/bin/bash"
```
