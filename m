From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compton-git: 2016-08-10 -> 2018-05-21
Date: Thu, 31 May 2018 17:20:43 +0000
Message-ID: <41317.c393607947@nixpkgs.nixlore.dev>
In-Reply-To: <41317@nixpkgs.nixlore.dev>
References: <41317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41317#issuecomment-393607947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41317&attempt_id=62db8524-a40a-4669-a8fd-4b61a2a6334e)

Attempted: compton-git

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21
shrinking /nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21/bin/compton
gzipping man pages under /nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21/bin
patching script interpreter paths in /nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21
/nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21/bin/compton-trans: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21...
/nix/store/kah9jqjpkskzwjcx3rsq8wiq8wbwjbjb-compton-git-2018-05-21
```
