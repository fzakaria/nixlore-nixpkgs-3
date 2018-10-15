From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove dontCheck
Date: Mon, 15 Oct 2018 16:11:28 +0000
Message-ID: <47111.c429916583@nixpkgs.nixlore.dev>
In-Reply-To: <47111@nixpkgs.nixlore.dev>
References: <47111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47111#issuecomment-429916583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47111&attempt_id=83f24a0e-8599-40d5-9241-cdad950055f2)

Attempted: haskellPackages.hasktags

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n50l8paa0jdlgp806mzrgqj759y4wdd0-hasktags-0.71.2/lib  /nix/store/n50l8paa0jdlgp806mzrgqj759y4wdd0-hasktags-0.71.2/bin
patching script interpreter paths in /nix/store/n50l8paa0jdlgp806mzrgqj759y4wdd0-hasktags-0.71.2
checking for references to /build in /nix/store/n50l8paa0jdlgp806mzrgqj759y4wdd0-hasktags-0.71.2...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/f00l2zkqjny6n359qkrfr2bh2vg3l0s3-hasktags-0.71.2-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f00l2zkqjny6n359qkrfr2bh2vg3l0s3-hasktags-0.71.2-doc
checking for references to /build in /nix/store/f00l2zkqjny6n359qkrfr2bh2vg3l0s3-hasktags-0.71.2-doc...
/nix/store/n50l8paa0jdlgp806mzrgqj759y4wdd0-hasktags-0.71.2
```
