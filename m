From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseeffects: init at 4.1.3
Date: Sun, 08 Jul 2018 23:54:25 +0000
Message-ID: <43236.c403327070@nixpkgs.nixlore.dev>
In-Reply-To: <43236@nixpkgs.nixlore.dev>
References: <43236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43236#issuecomment-403327070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43236&attempt_id=b3ae90a0-99c0-4f16-b21d-54f6d8e1ea93)

Attempted: gst_all_1.gst-plugins-bad, pulseeffects

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3/bin/pulseeffects
shrinking RPATHs of ELF executables and libraries in /nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3
shrinking /nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3/bin/.pulseeffects-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3/bin 
patching script interpreter paths in /nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3
checking for references to /tmp/nix-build-pulseeffects-4.1.3.drv-0 in /nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3...
/nix/store/b5llah3h75gi0124kq7gjrg0rb1zqrbm-gst-plugins-bad-1.14.0
/nix/store/xqrmjq85gnh4kw7szcqjpx9hg7q3d52q-pulseeffects-4.1.3
```
