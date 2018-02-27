From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwalletcli: 3.00 -> 3.01
Date: Tue, 27 Feb 2018 05:21:39 +0000
Message-ID: <35748.c368751130@nixpkgs.nixlore.dev>
In-Reply-To: <35748@nixpkgs.nixlore.dev>
References: <35748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35748#issuecomment-368751130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35748&attempt_id=e89c18f8-fbaf-4447-ae3d-f2e53e03540d)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01
shrinking /nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01/bin/kwalletcli
gzipping man pages under /nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01/bin 
patching script interpreter paths in /nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01
checking for references to /tmp/nix-build-kwalletcli-3.01.drv-0 in /nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01...
postPatchMkspecs
/nix/store/088ja4dgf1lkpm5sddpvi5c7fc2k67sx-kwalletcli-3.01
```
