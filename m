From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ngspice: Update to version 27
Date: Tue, 07 Nov 2017 20:29:34 +0000
Message-ID: <31372.c342612186@nixpkgs.nixlore.dev>
In-Reply-To: <31372@nixpkgs.nixlore.dev>
References: <31372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31372#issuecomment-342612186
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build successfully with `nox-review pr` but it looks like some things are missing:

```shell
/nix/store/zay1xfzva3mhmwii8x8w6hkkq8356zzh-ngspice-27
├── [4.0K]  bin
│   └── [ 93K]  cmpp
├── [4.0K]  include
```

Where current v26 contains:
```shell
/nix/store/59vc3jd4fii2c1s79q6y2rcc6qj72pnc-ngspice-26/
├── [4.0K]  bin
│   ├── [ 97K]  cmpp
│   ├── [ 12K]  ngmakeidx
│   ├── [ 47K]  ngmultidec
│   ├── [722K]  ngnutmeg
│   ├── [ 21K]  ngproc2mod
│   ├── [ 86K]  ngsconvert
│   └── [5.7M]  ngspice
├── [4.0K]  lib
│   └── [4.0K]  ngspice
```
