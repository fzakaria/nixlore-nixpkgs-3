From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caps: fix build with glibc 2.27
Date: Thu, 12 Apr 2018 16:58:14 +0000
Message-ID: <38863.c380875089@nixpkgs.nixlore.dev>
In-Reply-To: <38863@nixpkgs.nixlore.dev>
References: <38863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38863#issuecomment-380875089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38863&attempt_id=996b0c30-a40e-4263-9518-1d4c260376d2)

Attempted: caps

Partial log (click to expand)
```
install -d /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24/share/ladspa/rdf
install -m 644 caps.rdf /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24/share/ladspa/rdf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24
shrinking /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24/lib/ladspa/caps.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24/lib
patching script interpreter paths in /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24
checking for references to /tmp/nix-build-caps-0.9.24.drv-0 in /nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24...
/nix/store/m4jg0kkpm5m6rsc6wqn0dhj8vnm550kb-caps-0.9.24
```
