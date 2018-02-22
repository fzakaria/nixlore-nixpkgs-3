From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.1.6 -> 0.1.7
Date: Thu, 22 Feb 2018 21:52:33 +0000
Message-ID: <35365.c367834825@nixpkgs.nixlore.dev>
In-Reply-To: <35365@nixpkgs.nixlore.dev>
References: <35365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35365#issuecomment-367834825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35365&attempt_id=b8e0facd-7e08-4786-874f-1094f0f545ec)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x0fnpan5wans4cg1svg804l6pf54cy8f-tectonic-0.1.7
shrinking /nix/store/x0fnpan5wans4cg1svg804l6pf54cy8f-tectonic-0.1.7/bin/tectonic
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0fnpan5wans4cg1svg804l6pf54cy8f-tectonic-0.1.7/bin
patching script interpreter paths in /nix/store/x0fnpan5wans4cg1svg804l6pf54cy8f-tectonic-0.1.7
checking for references to /build in /nix/store/x0fnpan5wans4cg1svg804l6pf54cy8f-tectonic-0.1.7...
/nix/store/x0fnpan5wans4cg1svg804l6pf54cy8f-tectonic-0.1.7
```
