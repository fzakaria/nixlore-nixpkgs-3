From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.10 -> 0.5.10.1
Date: Thu, 17 May 2018 15:04:50 +0000
Message-ID: <40677.c389899399@nixpkgs.nixlore.dev>
In-Reply-To: <40677@nixpkgs.nixlore.dev>
References: <40677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40677#issuecomment-389899399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40677&attempt_id=cc2ca761-8f4d-44a2-b6f4-8f9abda54d5e)

Attempted: dash

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dash-0.5.10.1.drv-0/dash-0.5.10.1'
make[1]: Leaving directory '/private/tmp/nix-build-dash-0.5.10.1.drv-0/dash-0.5.10.1'
post-installation fixup
gzipping man pages under /nix/store/qgpy7yd6vn12gphc3c8ihy7pn9j00mwn-dash-0.5.10.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgpy7yd6vn12gphc3c8ihy7pn9j00mwn-dash-0.5.10.1/bin
patching script interpreter paths in /nix/store/qgpy7yd6vn12gphc3c8ihy7pn9j00mwn-dash-0.5.10.1
/nix/store/qgpy7yd6vn12gphc3c8ihy7pn9j00mwn-dash-0.5.10.1
```
