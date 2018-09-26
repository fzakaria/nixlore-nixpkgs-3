From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport the noti package to 18.09
Date: Wed, 26 Sep 2018 17:09:13 +0000
Message-ID: <47396.c424796126@nixpkgs.nixlore.dev>
In-Reply-To: <47396@nixpkgs.nixlore.dev>
References: <47396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47396#issuecomment-424796126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47396&attempt_id=183fc048-90ff-4392-adba-b6880f8aad19)

Attempted: noti

Partial log (click to expand)
```
Removing empty /nix/store/dhyfc0lh6m22kh0365cn5347nw1i18vh-noti-3.1.0/share/ and (possibly) its parents
shrinking RPATHs of ELF executables and libraries in /nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin
shrinking /nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin/bin/noti
gzipping man pages under /nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin/bin
patching script interpreter paths in /nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin
checking for references to /build in /nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/z146n7w3jln39avif4lvs3qs2v9r7hdh-noti-3.1.0-bin
```
