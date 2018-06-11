From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynisher: init at 0.4.2
Date: Mon, 11 Jun 2018 15:59:46 +0000
Message-ID: <41837.c396294881@nixpkgs.nixlore.dev>
In-Reply-To: <41837@nixpkgs.nixlore.dev>
References: <41837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41837#issuecomment-396294881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41837&attempt_id=ef37fb36-b2fe-4688-b387-f2b2c3e5e4c5)

Attempted: python2.pkgs.pynisher, python3.pkgs.pynisher

Partial log (click to expand)
```
Successfully installed pynisher-0.4.2
/build/pynisher-0.4.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y09p768d0jc84lasn74xhxqh9w1s6bm5-python3.6-pynisher-0.4.2
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y09p768d0jc84lasn74xhxqh9w1s6bm5-python3.6-pynisher-0.4.2/lib
patching script interpreter paths in /nix/store/y09p768d0jc84lasn74xhxqh9w1s6bm5-python3.6-pynisher-0.4.2
checking for references to /build in /nix/store/y09p768d0jc84lasn74xhxqh9w1s6bm5-python3.6-pynisher-0.4.2...
/nix/store/g6kxyfwkcq13m1hb5skv2pjr5azpj3a6-python2.7-pynisher-0.4.2
/nix/store/y09p768d0jc84lasn74xhxqh9w1s6bm5-python3.6-pynisher-0.4.2
```
