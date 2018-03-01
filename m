From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: fix build
Date: Thu, 01 Mar 2018 14:30:09 +0000
Message-ID: <36164.c369609086@nixpkgs.nixlore.dev>
In-Reply-To: <36164@nixpkgs.nixlore.dev>
References: <36164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36164#issuecomment-369609086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36164&attempt_id=88907b33-ec5e-48b3-bda4-3dc8b7b3076c)

Partial log (click to expand)
```
Installation Successful
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2
shrinking /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2/sbin/pgmanage
gzipping man pages under /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2/share/man/
stripping (with flags -S) in /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2/sbin
patching script interpreter paths in /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2
checking for references to /build in /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2...
moving /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2/sbin/* to /nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2/bin
/nix/store/5hj3mnh7jkh3jv5ggz3b884wdfa0672a-pgmanage-10.0.2
```
