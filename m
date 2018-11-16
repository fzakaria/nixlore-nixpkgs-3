From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Fri, 16 Nov 2018 01:38:49 +0000
Message-ID: <49807.c439252224@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-439252224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49807&attempt_id=fe3e4599-d049-4914-9431-0c65da552e4a)

Attempted: gophernotes

Partial log (click to expand)
```
}
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dynzgchgqfii1c0h6vqk6v0jxcwcxsgg-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
shrinking /nix/store/dynzgchgqfii1c0h6vqk6v0jxcwcxsgg-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin/gophernotes
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dynzgchgqfii1c0h6vqk6v0jxcwcxsgg-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin/bin
patching script interpreter paths in /nix/store/dynzgchgqfii1c0h6vqk6v0jxcwcxsgg-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
checking for references to /build in /nix/store/dynzgchgqfii1c0h6vqk6v0jxcwcxsgg-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/dynzgchgqfii1c0h6vqk6v0jxcwcxsgg-gophernotes-unstable-b58dd906c43c1ef0b5976b150872c79f82daafcd-bin
```
