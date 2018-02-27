From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsyncd: 2.1.6 -> 2.2.2
Date: Tue, 27 Feb 2018 06:29:26 +0000
Message-ID: <35828.c368761828@nixpkgs.nixlore.dev>
In-Reply-To: <35828@nixpkgs.nixlore.dev>
References: <35828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35828#issuecomment-368761828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35828&attempt_id=6bf56e13-ab97-4197-be45-3ada5d6fb8c5)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2/man to /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2
shrinking /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2/bin/lsyncd
gzipping man pages under /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2/bin
patching script interpreter paths in /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2
checking for references to /build in /nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2...
/nix/store/wvmn6ly31wcjwl5f23igrzcpcz5ykrmr-lsyncd-2.2.2
```
