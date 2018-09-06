From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Thu, 06 Sep 2018 22:35:06 +0000
Message-ID: <46220.c419263207@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-419263207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=8f47ea2b-ffad-40e9-b0c5-53bb68c7e5ed)

Attempted: p11-kit

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/08ycyvsk0a36zbpkp9qp1q0zcbxa6bsk-p11-kit-0.23.14-dev/lib/pkgconfig/p11-kit-1.pc' includedir to output /nix/store/08ycyvsk0a36zbpkp9qp1q0zcbxa6bsk-p11-kit-0.23.14-dev
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1xynp6gr4dp6bfb1m1d7fkwrb7h5glq-p11-kit-0.23.14/lib  /nix/store/x1xynp6gr4dp6bfb1m1d7fkwrb7h5glq-p11-kit-0.23.14/libexec
patching script interpreter paths in /nix/store/x1xynp6gr4dp6bfb1m1d7fkwrb7h5glq-p11-kit-0.23.14
/nix/store/x1xynp6gr4dp6bfb1m1d7fkwrb7h5glq-p11-kit-0.23.14/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/08ycyvsk0a36zbpkp9qp1q0zcbxa6bsk-p11-kit-0.23.14-dev/lib  /nix/store/08ycyvsk0a36zbpkp9qp1q0zcbxa6bsk-p11-kit-0.23.14-dev/bin
patching script interpreter paths in /nix/store/08ycyvsk0a36zbpkp9qp1q0zcbxa6bsk-p11-kit-0.23.14-dev
/nix/store/x1xynp6gr4dp6bfb1m1d7fkwrb7h5glq-p11-kit-0.23.14
```
