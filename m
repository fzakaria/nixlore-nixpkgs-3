From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 15:30:21 +0000
Message-ID: <40391.c388562803@nixpkgs.nixlore.dev>
In-Reply-To: <40391@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#issuecomment-388562803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40391&attempt_id=5265a0a8-9adb-468c-8cd2-bd334ae8d10b)

Attempted: truffleHog

Partial log (click to expand)
```
Successfully installed truffleHog-2.0.91
/build/truffleHog-2.0.91
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91/lib  /nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91/bin
patching script interpreter paths in /nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91
checking for references to /build in /nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91...
wrapping `/nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91/bin/trufflehog'...
/nix/store/3jd06ccjdiwr03b9qi2wg5p2g9kfwf42-truffleHog-2.0.91
```
