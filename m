From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update my packages
Date: Thu, 05 Apr 2018 10:26:19 +0000
Message-ID: <38456.c378890402@nixpkgs.nixlore.dev>
In-Reply-To: <38456@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456#issuecomment-378890402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38456&attempt_id=5ef2020f-970c-4d19-a3cb-7314d5ef35a6)

Attempted: fava

Partial log (click to expand)
```
Successfully installed fava-1.7
/build/fava-1.7
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7/lib  /nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7/bin
patching script interpreter paths in /nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7
checking for references to /build in /nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7...
wrapping `/nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7/bin/fava'...
/nix/store/7kh7365f7y7zk6y285pmjvz7bjy4ar9w-fava-1.7
```
