From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyo3-pack: init at 0.3.8
Date: Thu, 25 Oct 2018 14:56:24 +0000
Message-ID: <46754.c433084029@nixpkgs.nixlore.dev>
In-Reply-To: <46754@nixpkgs.nixlore.dev>
References: <46754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46754#issuecomment-433084029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46754&attempt_id=52aeaa4f-653e-4604-9550-1f7b4b926c70)

Attempted: pyo3-pack

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 11m 38s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xqrn5kwflwng0d85ah8nnsra8hk58mi8-pyo3-pack-0.3.8
shrinking /nix/store/xqrn5kwflwng0d85ah8nnsra8hk58mi8-pyo3-pack-0.3.8/bin/pyo3-pack
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqrn5kwflwng0d85ah8nnsra8hk58mi8-pyo3-pack-0.3.8/bin
patching script interpreter paths in /nix/store/xqrn5kwflwng0d85ah8nnsra8hk58mi8-pyo3-pack-0.3.8
checking for references to /build in /nix/store/xqrn5kwflwng0d85ah8nnsra8hk58mi8-pyo3-pack-0.3.8...
/nix/store/xqrn5kwflwng0d85ah8nnsra8hk58mi8-pyo3-pack-0.3.8
```
