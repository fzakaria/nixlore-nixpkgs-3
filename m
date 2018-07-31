From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.4 -> 0.5
Date: Tue, 31 Jul 2018 21:20:12 +0000
Message-ID: <44273.c409371667@nixpkgs.nixlore.dev>
In-Reply-To: <44273@nixpkgs.nixlore.dev>
References: <44273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44273#issuecomment-409371667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44273&attempt_id=a89e600f-3187-4b3c-94c0-030ce30b9946)

Attempted: memo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5
gzipping man pages under /nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5/bin
patching script interpreter paths in /nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5
/nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5...
/nix/store/rd1jzz81fnlm518155xvaq3cka6wdf17-memo-0.5
```
