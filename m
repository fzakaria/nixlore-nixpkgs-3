From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.10.0
Date: Sun, 28 Oct 2018 11:40:41 +0000
Message-ID: <49331.c433697430@nixpkgs.nixlore.dev>
In-Reply-To: <49331@nixpkgs.nixlore.dev>
References: <49331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49331#issuecomment-433697430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49331&attempt_id=2df7e28b-e477-4e0c-93bb-f5e37e29aeaa)

Attempted: pijul

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 4m 45s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0
shrinking /nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0/bin/pijul
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0/bin
patching script interpreter paths in /nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0
checking for references to /build in /nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0...
/nix/store/spvpga9giv4nd2nm78rpp77dh2plriyl-pijul-0.10.0
```
