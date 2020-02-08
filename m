From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsduck: init at 3.19-1520
Date: Sat, 08 Feb 2020 17:50:19 +0000
Message-ID: <78131.c583760173@nixpkgs.nixlore.dev>
In-Reply-To: <78131@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131#issuecomment-583760173
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/1p2fja8d3i583sfkn68gznmlhmvsi9si-tsduck-3.19-1520.drv' failed with exit code 2; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  build flags: SHELL=/nix/store/715fljdrspphbdk255r729zxp4w7lcgk-bash-4.4-p23/bin/bash NOPCSC=1 LDFLAGS_EXTRA=/nix/store/wwaln2rihi440sybf79ij0lif73sm8ic-dtapi-2019.11.0/Lib/GCC5.1_CXX11_ABI1/DTAPI64.o
  ./dtapi-config.sh --url >LinuxSDK.version
  curl: (6) Could not resolve host: www.dektec.com
  curl: (6) Could not resolve host: www.dektec.com
  dtapi-config.sh: cannot locate LinuxSDK location from Dektec
  make[1]: *** [Makefile:71: geturl] Error 1
  make: *** [Makefile:58: default] Error 2
cannot build derivation '/nix/store/i3g93hp5y6j5dsyxr5h646y6msiilibb-env.drv': 1 dependencies couldn't be built
```
