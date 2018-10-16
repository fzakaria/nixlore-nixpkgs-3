From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 1.0.0 -> 1.0.1
Date: Tue, 16 Oct 2018 05:35:53 +0000
Message-ID: <48514.c430106908@nixpkgs.nixlore.dev>
In-Reply-To: <48514@nixpkgs.nixlore.dev>
References: <48514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48514#issuecomment-430106908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48514&attempt_id=0196dbc4-81d3-4288-b007-cd0d4f7910bc)

Attempted: flatpak-builder

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jqa0g8d3iwwqjf3sfnvgd55dzimqzi3r-flatpak-builder-1.0.1-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jqa0g8d3iwwqjf3sfnvgd55dzimqzi3r-flatpak-builder-1.0.1-doc
checking for references to /build in /nix/store/jqa0g8d3iwwqjf3sfnvgd55dzimqzi3r-flatpak-builder-1.0.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/7zrdw1xw0r5ksy3318y0hzlhcnmkw8pq-flatpak-builder-1.0.1-man
gzipping man pages under /nix/store/7zrdw1xw0r5ksy3318y0hzlhcnmkw8pq-flatpak-builder-1.0.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7zrdw1xw0r5ksy3318y0hzlhcnmkw8pq-flatpak-builder-1.0.1-man
checking for references to /build in /nix/store/7zrdw1xw0r5ksy3318y0hzlhcnmkw8pq-flatpak-builder-1.0.1-man...
/nix/store/zhfqmr6k28kn239zxscp6px7zvvj0zb8-flatpak-builder-1.0.1
```
