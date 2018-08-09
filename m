From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysvtools: fix build
Date: Thu, 09 Aug 2018 19:47:01 +0000
Message-ID: <44834.c411875037@nixpkgs.nixlore.dev>
In-Reply-To: <44834@nixpkgs.nixlore.dev>
References: <44834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44834#issuecomment-411875037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44834&attempt_id=928de9d3-577a-48ef-a901-6adfe74ef5b7)

Attempted: sysvtools

Partial log (click to expand)
```
shrinking /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/bin/killall5
shrinking /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/bin/utmpdump
shrinking /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/sbin/sulogin
gzipping man pages under /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/bin  /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/sbin
patching script interpreter paths in /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89
checking for references to /build in /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89...
moving /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/sbin/* to /nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89/bin
/nix/store/dx6b7y0ahc9h56viwz4ph9dkxln074lf-sysvtools-2.89
```
