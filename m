From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pygobject2: 2.28.6 -> 2.28.7
Date: Fri, 20 Dec 2019 20:48:09 +0000
Message-ID: <75627.c568081949@nixpkgs.nixlore.dev>
In-Reply-To: <75627@nixpkgs.nixlore.dev>
References: <75627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75627#issuecomment-568081949
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master this fails to build:
```
/nix/store/xb062l4b76zyhq6grqf4iyfdikkpg8fl-bash-4.4-p23/bin/bash /build/pygobject-2.28.7/install-sh -d /nix/store/lgvyv8c87zj5slk54zsxw77dc6257j09-python3.7-pygobject-2.28.7/lib/python3.7/site-packages
echo "gtk-2.0" > /nix/store/lgvyv8c87zj5slk54zsxw77dc6257j09-python3.7-pygobject-2.28.7/lib/python3.7/site-packages/pygtk.pth
 /nix/store/d7hlkykjjqs3f200jnmjm1y2hzgvbqa8-coreutils-8.31/bin/mkdir -p '/nix/store/lgvyv8c87zj5slk54zsxw77dc6257j09-python3.7-pygobject-2.28.7/lib/pkgconfig'
 /nix/store/d7hlkykjjqs3f200jnmjm1y2hzgvbqa8-coreutils-8.31/bin/install -c -m 644 pygobject-2.0.pc '/nix/store/lgvyv8c87zj5slk54zsxw77dc6257j09-python3.7-pygobject-2.28.7/lib/pkgconfig'
make[2]: Leaving directory '/build/pygobject-2.28.7'
make[1]: Leaving directory '/build/pygobject-2.28.7'
chmod: missing operand after ‘a-x’
Try 'chmod --help' for more information.
```
