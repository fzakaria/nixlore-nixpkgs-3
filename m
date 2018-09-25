From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brightnessctl: 0.3.2 -> 0.4
Date: Tue, 25 Sep 2018 15:25:34 +0000
Message-ID: <47336.c424389169@nixpkgs.nixlore.dev>
In-Reply-To: <47336@nixpkgs.nixlore.dev>
References: <47336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47336#issuecomment-424389169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47336&attempt_id=cd5bbf58-d70e-464f-b865-627a850ecbf5)

Attempted: brightnessctl

Partial log (click to expand)
```
make: 'install_udev_rules' is up to date.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4
shrinking /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4/bin/brightnessctl
gzipping man pages under /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4/lib  /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4/bin
patching script interpreter paths in /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4
checking for references to /build in /nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4...
/nix/store/9kz5x6zs68ysgd85jd75wkmhq6m6c6j3-brightnessctl-0.4
```
