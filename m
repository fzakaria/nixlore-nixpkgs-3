From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtchan: init at v0.100
Date: Mon, 14 May 2018 23:13:39 +0000
Message-ID: <40471.c388991960@nixpkgs.nixlore.dev>
In-Reply-To: <40471@nixpkgs.nixlore.dev>
References: <40471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40471#issuecomment-388991960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40471&attempt_id=4f98d9f6-d4d8-45c0-8641-ec4658966b10)

Attempted: qtchan

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v3g9d01smn2vhad84kb7656vzqiz38p0-qtchan-0.100
shrinking /nix/store/v3g9d01smn2vhad84kb7656vzqiz38p0-qtchan-0.100/bin/qtchan
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3g9d01smn2vhad84kb7656vzqiz38p0-qtchan-0.100/bin
patching script interpreter paths in /nix/store/v3g9d01smn2vhad84kb7656vzqiz38p0-qtchan-0.100
checking for references to /build in /nix/store/v3g9d01smn2vhad84kb7656vzqiz38p0-qtchan-0.100...
postPatchMkspecs
postPatchMkspecs
/nix/store/v3g9d01smn2vhad84kb7656vzqiz38p0-qtchan-0.100
```
