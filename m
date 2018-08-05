From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: fix session chooser (backport to 18.03)
Date: Sun, 05 Aug 2018 14:29:57 +0000
Message-ID: <44449.c410523940@nixpkgs.nixlore.dev>
In-Reply-To: <44449@nixpkgs.nixlore.dev>
References: <44449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44449#issuecomment-410523940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44449&attempt_id=a6130479-4181-4cf0-8e5d-a950ae5af2bc)

Attempted: gnome3.gdm, gnome3.gnome-shell

Partial log (click to expand)
```
shrinking /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/bin/.gnome-shell-wrapped
shrinking /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/libexec/.gnome-shell-perf-helper-wrapped
shrinking /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/libexec/.gnome-shell-portal-helper-wrapped
shrinking /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/libexec/.gnome-shell-calendar-server-wrapped
shrinking /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/libexec/.gnome-shell-hotplug-sniffer-wrapped
gzipping man pages under /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/lib  /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/libexec  /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2/bin
patching script interpreter paths in /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2
checking for references to /build in /nix/store/k9i7lgs7bnx5v31vppdzf8n8jiyf4jny-gnome-shell-3.26.2...
```
