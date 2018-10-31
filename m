From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] youtube-dl: backports
Date: Wed, 31 Oct 2018 13:56:59 +0000
Message-ID: <49523.c434696478@nixpkgs.nixlore.dev>
In-Reply-To: <49523@nixpkgs.nixlore.dev>
References: <49523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49523#issuecomment-434696478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49523&attempt_id=3626c695-c132-42ec-8640-4df64cf5174e)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.10.29
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29
gzipping man pages under /nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29/lib  /nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29/bin
patching script interpreter paths in /nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29
checking for references to /build in /nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29...
wrapping `/nix/store/3x6482r180qfwai18lklcax6z4mccf1k-python3.6-youtube-dl-2018.10.29/bin/youtube-dl'...
```
