From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: depend on fftw for fft feature
Date: Sun, 03 Jun 2018 16:50:10 +0000
Message-ID: <41409.c394175207@nixpkgs.nixlore.dev>
In-Reply-To: <41409@nixpkgs.nixlore.dev>
References: <41409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41409#issuecomment-394175207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41409&attempt_id=78217876-59aa-46cf-894f-bb95499141c9)

Attempted: imagemagick

Partial log (click to expand)
```
/nix/store/srfdgh6hc5s0qnpwrqacki7fnp34nwh0-imagemagick-6.9.9-34-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/srfdgh6hc5s0qnpwrqacki7fnp34nwh0-imagemagick-6.9.9-34-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/srfdgh6hc5s0qnpwrqacki7fnp34nwh0-imagemagick-6.9.9-34-dev/bin/Magick-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/srfdgh6hc5s0qnpwrqacki7fnp34nwh0-imagemagick-6.9.9-34-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/srfdgh6hc5s0qnpwrqacki7fnp34nwh0-imagemagick-6.9.9-34-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/yac1a26mm4imar9cwl2iais7p8ybcgx9-imagemagick-6.9.9-34-doc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yac1a26mm4imar9cwl2iais7p8ybcgx9-imagemagick-6.9.9-34-doc
checking for references to /build in /nix/store/yac1a26mm4imar9cwl2iais7p8ybcgx9-imagemagick-6.9.9-34-doc...
/nix/store/j7wzidwfrydh13x3yydnhc93fs0x19hn-imagemagick-6.9.9-34
```
