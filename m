From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: fixup zsh autocompletion
Date: Thu, 04 Oct 2018 07:17:26 +0000
Message-ID: <47854.c426910967@nixpkgs.nixlore.dev>
In-Reply-To: <47854@nixpkgs.nixlore.dev>
References: <47854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47854#issuecomment-426910967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47854&attempt_id=704edef3-98ce-44d9-8792-5a9abc3365ef)

Attempted: khard

Partial log (click to expand)
```
  The script khard is installed in '/nix/store/7bs0nxds62d4fphmx5lw1pf1sxwl2cka-khard-0.12.2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed khard-0.12.2
/private/tmp/nix-build-khard-0.12.2.drv-0/khard-0.12.2
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bs0nxds62d4fphmx5lw1pf1sxwl2cka-khard-0.12.2/lib  /nix/store/7bs0nxds62d4fphmx5lw1pf1sxwl2cka-khard-0.12.2/bin
patching script interpreter paths in /nix/store/7bs0nxds62d4fphmx5lw1pf1sxwl2cka-khard-0.12.2
wrapping `/nix/store/7bs0nxds62d4fphmx5lw1pf1sxwl2cka-khard-0.12.2/bin/khard'...
/nix/store/7bs0nxds62d4fphmx5lw1pf1sxwl2cka-khard-0.12.2
```
