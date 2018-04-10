From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 0.2.99.3 -> 0.2.99.4
Date: Tue, 10 Apr 2018 19:37:43 +0000
Message-ID: <38699.c380221887@nixpkgs.nixlore.dev>
In-Reply-To: <38699@nixpkgs.nixlore.dev>
References: <38699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38699#issuecomment-380221887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38699&attempt_id=3babbdf7-cb99-45e8-90d4-284bc64bf93f)

Attempted: synapse

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4
shrinking /nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4/bin/synapse
gzipping man pages under /nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4/bin
patching script interpreter paths in /nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4
checking for references to /build in /nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4...
/nix/store/k2gdl7g3r05d0a53j97w3kkrqwgnzd8n-synapse-0.2.99.4
```
