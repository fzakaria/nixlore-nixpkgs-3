From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Wed, 24 Oct 2018 13:37:39 +0000
Message-ID: <48733.c432659142@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-432659142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48733&attempt_id=0d91069b-81d4-4cf1-b84c-a16d76acaddc)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/bp7p66h75n1xrcjf21z3n0wd5gbdckfz-mesa-noglu-18.2.3-drivers/lib
patching script interpreter paths in /nix/store/bp7p66h75n1xrcjf21z3n0wd5gbdckfz-mesa-noglu-18.2.3-drivers
checking for references to /build in /nix/store/bp7p66h75n1xrcjf21z3n0wd5gbdckfz-mesa-noglu-18.2.3-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/1xrj8iq49yghjyp2d0k31wjky8jfii6w-mesa-noglu-18.2.3-osmesa
shrinking /nix/store/1xrj8iq49yghjyp2d0k31wjky8jfii6w-mesa-noglu-18.2.3-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1xrj8iq49yghjyp2d0k31wjky8jfii6w-mesa-noglu-18.2.3-osmesa/lib
patching script interpreter paths in /nix/store/1xrj8iq49yghjyp2d0k31wjky8jfii6w-mesa-noglu-18.2.3-osmesa
checking for references to /build in /nix/store/1xrj8iq49yghjyp2d0k31wjky8jfii6w-mesa-noglu-18.2.3-osmesa...
/nix/store/88gl8b92fz5x9nqr4ql1xrnldl9a3nkz-mesa-noglu-18.2.3
```
