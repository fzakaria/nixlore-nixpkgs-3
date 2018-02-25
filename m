From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgpatchtools: init at 0.3
Date: Sun, 25 Feb 2018 16:24:17 +0000
Message-ID: <35552.c368322605@nixpkgs.nixlore.dev>
In-Reply-To: <35552@nixpkgs.nixlore.dev>
References: <35552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35552#issuecomment-368322605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35552&attempt_id=b5553cde-cb25-4521-adad-1339dbb64e9d)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3
shrinking /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3/bin/BlockImageVerify
shrinking /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3/bin/ApplyPatch
shrinking /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3/bin/imgdiff
shrinking /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3/bin/BlockImageUpdate
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3/bin 
patching script interpreter paths in /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3
checking for references to /tmp/nix-build-imgpatchtools-0.3.drv-0 in /nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3...
/nix/store/6mran4wqm6l9p2wxkrrhdq81gcpbcj5j-imgpatchtools-0.3
```
