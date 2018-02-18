From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Sun, 18 Feb 2018 18:27:31 +0000
Message-ID: <34872.c366536177@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-366536177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34872&attempt_id=3e7ff016-f29f-4bc1-b518-bea08dbee7c8)

Partial log (click to expand)
```
collision between `/nix/store/003d91yhs72g120rkshp2d2hqsvi2368-gcc-6.4.0-lib/lib64/libgcc_s.so.1' and `/nix/store/jz04c5060whhj9my2qvj9hkh39qjf1q6-glibc-multi-2.26-131/lib64/libgcc_s.so.1'
collision between `/nix/store/003d91yhs72g120rkshp2d2hqsvi2368-gcc-6.4.0-lib/lib/libgcc_s.so' and `/nix/store/jz04c5060whhj9my2qvj9hkh39qjf1q6-glibc-multi-2.26-131/lib/libgcc_s.so'
collision between `/nix/store/003d91yhs72g120rkshp2d2hqsvi2368-gcc-6.4.0-lib/lib/libgcc_s.so.1' and `/nix/store/jz04c5060whhj9my2qvj9hkh39qjf1q6-glibc-multi-2.26-131/lib/libgcc_s.so.1'
collision between `/nix/store/8rkq0dwlgq7cs8gqkay7h1crwr42ksfv-shadow-4.5/etc/login.defs' and `/nix/store/0hpxc2mas6zs9zjzwsr10kkldf7cjv90-conda-shell-chrootenv-etc/etc/login.defs'
collision between `/nix/store/8rkq0dwlgq7cs8gqkay7h1crwr42ksfv-shadow-4.5/etc/pam.d' and `/nix/store/0hpxc2mas6zs9zjzwsr10kkldf7cjv90-conda-shell-chrootenv-etc/etc/pam.d'
created 1163 symlinks in user environment
building path(s) ‘/nix/store/cis6hnx4rybdwhr8hff3ky53h54j2vgf-conda-shell-fhs’
building path(s) ‘/nix/store/b855pc8fvya2kpy23067cnpqz71dk1hj-conda-shell-init’
building path(s) ‘/nix/store/imfgcmhkjib8jdppcb4v27l8i3kdsbwr-conda-shell’
/nix/store/imfgcmhkjib8jdppcb4v27l8i3kdsbwr-conda-shell
```
