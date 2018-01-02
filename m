From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbmon: init at 0.1
Date: Tue, 02 Jan 2018 21:55:28 +0000
Message-ID: <33345.r86254640@nixpkgs.nixlore.dev>
In-Reply-To: <33345@nixpkgs.nixlore.dev>
References: <33345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33345#pullrequestreview-86254640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
gcc -Wall -O2 -std=c99 main.c -o xkbmon -lX11
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9jpkxqcygihy82ja2w722vnniyp04b45-xkbmon-0.1
shrinking /nix/store/9jpkxqcygihy82ja2w722vnniyp04b45-xkbmon-0.1/bin/xkbmon
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jpkxqcygihy82ja2w722vnniyp04b45-xkbmon-0.1/bin 
patching script interpreter paths in /nix/store/9jpkxqcygihy82ja2w722vnniyp04b45-xkbmon-0.1
checking for references to /tmp/nix-build-xkbmon-0.1.drv-0 in /nix/store/9jpkxqcygihy82ja2w722vnniyp04b45-xkbmon-0.1...
/nix/store/9jpkxqcygihy82ja2w722vnniyp04b45-xkbmon-0.1
```
