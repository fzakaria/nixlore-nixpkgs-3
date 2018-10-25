From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyo3-pack: init at 0.3.8
Date: Thu, 25 Oct 2018 14:58:26 +0000
Message-ID: <46754.c433084842@nixpkgs.nixlore.dev>
In-Reply-To: <46754@nixpkgs.nixlore.dev>
References: <46754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46754#issuecomment-433084842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46754&attempt_id=70f90ab5-5a78-48c6-9d41-e31d918dc333)

Attempted: pyo3-pack

Partial log (click to expand)
```
   Compiling hyper-tls v0.3.1
   Compiling reqwest v0.9.2
   Compiling pyo3-pack v0.3.68 (file:///private/tmp/nix-build-pyo3-pack-0.3.8.drv-0/source)
    Finished release [optimized] target(s) in 6m 55s
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p38v9wi3yqb7l69knr29mha6khljcppa-pyo3-pack-0.3.8/bin
patching script interpreter paths in /nix/store/p38v9wi3yqb7l69knr29mha6khljcppa-pyo3-pack-0.3.8
/nix/store/p38v9wi3yqb7l69knr29mha6khljcppa-pyo3-pack-0.3.8
```
