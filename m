From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.26 -> 14.29.28
Date: Sat, 10 Nov 2018 00:33:56 +0000
Message-ID: <50092.c437537569@nixpkgs.nixlore.dev>
In-Reply-To: <50092@nixpkgs.nixlore.dev>
References: <50092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50092#issuecomment-437537569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50092&attempt_id=9e23c287-f738-4833-a782-583086dd1f8f)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28/share/jsmol/validation.htm
  inflating: /nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28/share/jsmol/vibrate.htm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28/bin
patching script interpreter paths in /nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28
/nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/37j9kc9br9vqaxikha2i080pam9bsnbp-jmol-14.29.28...
```
