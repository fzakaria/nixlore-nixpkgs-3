From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pshs: 0.3.2 -> 0.3.3
Date: Thu, 15 Mar 2018 09:51:42 +0000
Message-ID: <37086.c373319917@nixpkgs.nixlore.dev>
In-Reply-To: <37086@nixpkgs.nixlore.dev>
References: <37086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37086#issuecomment-373319917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37086&attempt_id=110b3c6e-5526-44bc-83fc-b9dd6dfec86b)

Attempted: pshs

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/tmp/nix-build-pshs-0.3.3.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gvhbbqnlgy8y79fcvprkwdmn0dlihjm5-pshs-0.3.3
shrinking /nix/store/gvhbbqnlgy8y79fcvprkwdmn0dlihjm5-pshs-0.3.3/bin/pshs
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvhbbqnlgy8y79fcvprkwdmn0dlihjm5-pshs-0.3.3/bin 
patching script interpreter paths in /nix/store/gvhbbqnlgy8y79fcvprkwdmn0dlihjm5-pshs-0.3.3
checking for references to /tmp/nix-build-pshs-0.3.3.drv-0 in /nix/store/gvhbbqnlgy8y79fcvprkwdmn0dlihjm5-pshs-0.3.3...
/nix/store/gvhbbqnlgy8y79fcvprkwdmn0dlihjm5-pshs-0.3.3
```
