From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.14.50 -> 1.15.10; fix build
Date: Sun, 29 Apr 2018 16:46:33 +0000
Message-ID: <39678.c385264538@nixpkgs.nixlore.dev>
In-Reply-To: <39678@nixpkgs.nixlore.dev>
References: <39678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39678#issuecomment-385264538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39678&attempt_id=2cda7c09-3298-4957-88b4-4f70e0071b92)

Attempted: awscli

Partial log (click to expand)
```
Successfully installed awscli-1.15.10
/build/awscli-1.15.10
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10/lib  /nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10/bin
patching script interpreter paths in /nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10
checking for references to /build in /nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10...
wrapping `/nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10/bin/aws'...
wrapping `/nix/store/nik5dkhr5wd0sk2ncvjvf40y84790igf-awscli-1.15.10/bin/aws_completer'...
```
