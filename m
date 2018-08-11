From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Sat, 11 Aug 2018 16:40:17 +0000
Message-ID: <44904.c412286661@nixpkgs.nixlore.dev>
In-Reply-To: <44904@nixpkgs.nixlore.dev>
References: <44904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44904#issuecomment-412286661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44904&attempt_id=4efab11b-bc80-4366-b561-950395ace72d)

Attempted: dmd, dtools, dub, ldc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/24smil6pamjwqxg5a85ykg60mfsmd6rv-dubUnittests-1.10.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/24smil6pamjwqxg5a85ykg60mfsmd6rv-dubUnittests-1.10.0
checking for references to /build in /nix/store/24smil6pamjwqxg5a85ykg60mfsmd6rv-dubUnittests-1.10.0...
building '/nix/store/bpj900446fpr65dkm58b2b3b4crpcsnn-dub-1.10.0.drv'...
installing
/nix/store/j4fj8vb3805k4lff57nj9dfb44j31as1-dmd-2.081.1
/nix/store/zwzj9ivr1z0k755bwn8wg9crcwm2zph8-dtools-2.081.1
/nix/store/sqr942fy3dgnxwmk1lxjkjfxa8jrn9x7-dub-1.10.0
/nix/store/myqkxw4miya3l2l720vrmzdrqgmzlkla-ldc-1.10.0
```
