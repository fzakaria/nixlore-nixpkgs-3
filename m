From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.youtube-dl: 2018.03.26.1 -> 2018.04.16
Date: Fri, 20 Apr 2018 05:02:38 +0000
Message-ID: <39184.c382977203@nixpkgs.nixlore.dev>
In-Reply-To: <39184@nixpkgs.nixlore.dev>
References: <39184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39184#issuecomment-382977203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39184&attempt_id=f30b575e-e90d-4c7e-bf18-08aa72d09829)

Attempted: python27Packages.youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.4.16
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16
gzipping man pages under /nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16/lib  /nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16/bin
patching script interpreter paths in /nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16
checking for references to /build in /nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16...
wrapping `/nix/store/3y56rjlpgggv3bfl9xhh4vxkqrrp3akf-youtube-dl-2018.04.16/bin/youtube-dl'...
```
