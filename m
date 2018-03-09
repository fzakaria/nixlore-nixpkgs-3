From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.9 -> 0.23.10
Date: Fri, 09 Mar 2018 14:28:16 +0000
Message-ID: <36653.c371827059@nixpkgs.nixlore.dev>
In-Reply-To: <36653@nixpkgs.nixlore.dev>
References: <36653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36653#issuecomment-371827059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36653&attempt_id=7913f148-1e54-4cb3-a505-b312fe78e515)

Partial log (click to expand)
```
/nix/store/vlyrzfr51qhawwr24z4fpskah0fiaili-p11-kit-0.23.10/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/vlyrzfr51qhawwr24z4fpskah0fiaili-p11-kit-0.23.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev
shrinking /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev/bin/trust
shrinking /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev/bin/p11-kit
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev/lib  /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev/bin
patching script interpreter paths in /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev
checking for references to /build in /nix/store/fz5w5lpgc4a7h603g6sm8qnv99bvs8ri-p11-kit-0.23.10-dev...
/nix/store/vlyrzfr51qhawwr24z4fpskah0fiaili-p11-kit-0.23.10
```
