From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nvchecker: init at 1.1
Date: Sun, 14 Oct 2018 18:56:32 +0000
Message-ID: <48429.c429652155@nixpkgs.nixlore.dev>
In-Reply-To: <48429@nixpkgs.nixlore.dev>
References: <48429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48429#issuecomment-429652155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48429&attempt_id=e99718ce-c9bb-4e2c-beac-376359cf038d)

Attempted: python3Packages.nvchecker

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1/lib  /nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1/bin
patching script interpreter paths in /nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1
checking for references to /build in /nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1...
wrapping `/nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1/bin/nvcmp'...
wrapping `/nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1/bin/nvtake'...
wrapping `/nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1/bin/nvchecker'...
/nix/store/dnmx04mlq18yds02vhwn9bablg2azjmh-python3.6-nvchecker-1.1
```
