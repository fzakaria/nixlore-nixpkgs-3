From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: init at 5.14.7
Date: Sun, 04 Mar 2018 20:46:01 +0000
Message-ID: <35354.c370262471@nixpkgs.nixlore.dev>
In-Reply-To: <35354@nixpkgs.nixlore.dev>
References: <35354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35354#issuecomment-370262471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35354&attempt_id=17510490-be42-48b3-bd02-c121a394dcb5)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7
shrinking /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7/share/insomnia/insomnia
shrinking /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7/lib/libffmpeg.so
shrinking /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7/lib/libnode.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7/lib  /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7/bin 
patching script interpreter paths in /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7
checking for references to /tmp/nix-build-insomnia-5.14.7.drv-0 in /nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7...
/nix/store/nkzvj21iq8isyp10swh1kn01yb3cf6g3-insomnia-5.14.7
```
