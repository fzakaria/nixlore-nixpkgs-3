From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.1.0 -> 1.2.1
Date: Tue, 19 Jun 2018 21:10:57 +0000
Message-ID: <42274.c398547243@nixpkgs.nixlore.dev>
In-Reply-To: <42274@nixpkgs.nixlore.dev>
References: <42274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42274#issuecomment-398547243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42274&attempt_id=ae27eb42-703d-4d07-974c-846a7f219329)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1
shrinking /nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1/bin/fwup
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1/bin
patching script interpreter paths in /nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1
/nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1...
/nix/store/w074zwcz118g2jc1n1kn3srawf3g6xvk-fwup-1.2.1
```
