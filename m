From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.9 -> 1.10
Date: Tue, 03 Jul 2018 22:04:27 +0000
Message-ID: <42948.c402305436@nixpkgs.nixlore.dev>
In-Reply-To: <42948@nixpkgs.nixlore.dev>
References: <42948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42948#issuecomment-402305436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42948&attempt_id=17af2944-4a79-4fa9-8edf-84435441c5d0)

Attempted: shared-mime-info

Partial log (click to expand)
```
installing zh_HK.gmo as /nix/store/6k0g9fwiv294bj0ph8br4yzsc5w8y120-shared-mime-info-1.10/share/locale/zh_HK/LC_MESSAGES/shared-mime-info.mo
installing zh_TW.gmo as /nix/store/6k0g9fwiv294bj0ph8br4yzsc5w8y120-shared-mime-info-1.10/share/locale/zh_TW/LC_MESSAGES/shared-mime-info.mo
make[1]: Leaving directory '/private/tmp/nix-build-shared-mime-info-1.10.drv-0/shared-mime-info-1.10/po'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/6k0g9fwiv294bj0ph8br4yzsc5w8y120-shared-mime-info-1.10/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6k0g9fwiv294bj0ph8br4yzsc5w8y120-shared-mime-info-1.10/bin
patching script interpreter paths in /nix/store/6k0g9fwiv294bj0ph8br4yzsc5w8y120-shared-mime-info-1.10
/nix/store/6k0g9fwiv294bj0ph8br4yzsc5w8y120-shared-mime-info-1.10
```
