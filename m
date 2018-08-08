From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lftp: 4.8.3 -> 4.8.4
Date: Wed, 08 Aug 2018 20:40:39 +0000
Message-ID: <44754.c411544915@nixpkgs.nixlore.dev>
In-Reply-To: <44754@nixpkgs.nixlore.dev>
References: <44754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44754#issuecomment-411544915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44754&attempt_id=ce16502e-f214-4a67-9d96-e9456a2bb24a)

Attempted: lftp

Partial log (click to expand)
```
gzipping man pages under /nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/lib  /nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/bin
patching script interpreter paths in /nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4
/nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/share/lftp/import-netscape: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/share/lftp/xdg-move: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/share/lftp/import-ncftp: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4/bin/lftpget: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4...
/nix/store/98yrlmpmi8d8z4qra2rndy7sa3mr03vb-lftp-4.8.4
```
