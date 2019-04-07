From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Sun, 07 Apr 2019 14:02:50 +0000
Message-ID: <58989.c480593205@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#issuecomment-480593205
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks my build.
```
builder for '/nix/store/ghsyv8c8677jyqc9c16vxphgdvh6hrrh-R-3.5.3.drv' failed with exit code 1; last 10 log lines:
  -texlive-combined-2018/share/texmf/fonts/type1/public/amsfonts/cm/cmti10.pfb></
  nix/store/2yfzvjnsgzvv1vr3f00idncsshyzzkxq-texlive-combined-2018/share/texmf/fo
  nts/type1/public/amsfonts/cm/cmtt10.pfb></nix/store/2yfzvjnsgzvv1vr3f00idncsshy
  zzkxq-texlive-combined-2018/share/texmf/fonts/type1/public/amsfonts/cm/cmtt9.pf
  b>
  Output written on R-lang.pdf (60 pages, 374816 bytes).
  Transcript written on R-lang.log.
  installing R manuals in PDF format ...
  make[1]: Leaving directory '/build/R-3.5.3/doc/manual'
  /nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 99: /nix/store/l29hk8hpz3k8j4kha4p2mjvnhbax0d03-R-3.5.3/nix-support/undetected-runtime-dependencies: No such file or directory
cannot build derivation '/nix/store/hcz4in4mqix7kszjyp81d0cabnfmlsv7-R-3.5.3-wrapper.drv': 1 dependencies couldn't be built
```
