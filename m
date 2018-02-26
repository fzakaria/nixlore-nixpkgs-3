From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.4 -> 2.5
Date: Mon, 26 Feb 2018 06:04:07 +0000
Message-ID: <35620.c368399581@nixpkgs.nixlore.dev>
In-Reply-To: <35620@nixpkgs.nixlore.dev>
References: <35620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35620#issuecomment-368399581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35620&attempt_id=63b1abbc-dd44-45e3-9cc3-866fbf0ede97)

Partial log (click to expand)
```
shrinking /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/lib/dico/pcre.so
shrinking /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/lib/dico/gcide.so
shrinking /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/lib/dico/dictorg.so
shrinking /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/lib/libdico.so.1.0.0
gzipping man pages under /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/lib  /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/libexec  /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5/bin 
patching script interpreter paths in /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5
checking for references to /tmp/nix-build-dico-2.5.drv-0 in /nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5...
/nix/store/gd29d0p765hn7vy9772x64f9i3nfi3lw-dico-2.5
```
