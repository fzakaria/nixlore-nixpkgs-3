From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixnote2: init at 2.0.2
Date: Fri, 23 Feb 2018 05:08:43 +0000
Message-ID: <35217.c367911366@nixpkgs.nixlore.dev>
In-Reply-To: <35217@nixpkgs.nixlore.dev>
References: <35217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35217#issuecomment-367911366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35217&attempt_id=3aa29bff-1acb-432f-831d-c1854d3b54f6)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6prwql0dqycd3sy9fbh5c66vwjqypxq1-nixnote2-2.0.2
shrinking /nix/store/6prwql0dqycd3sy9fbh5c66vwjqypxq1-nixnote2-2.0.2/bin/nixnote2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6prwql0dqycd3sy9fbh5c66vwjqypxq1-nixnote2-2.0.2/bin 
patching script interpreter paths in /nix/store/6prwql0dqycd3sy9fbh5c66vwjqypxq1-nixnote2-2.0.2
checking for references to /tmp/nix-build-nixnote2-2.0.2.drv-0 in /nix/store/6prwql0dqycd3sy9fbh5c66vwjqypxq1-nixnote2-2.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/6prwql0dqycd3sy9fbh5c66vwjqypxq1-nixnote2-2.0.2
```
