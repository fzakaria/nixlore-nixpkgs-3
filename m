From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsduck: init at 3.19-1520
Date: Fri, 27 Nov 2020 17:58:46 +0000
Message-ID: <78131.r540124808@nixpkgs.nixlore.dev>
In-Reply-To: <78131@nixpkgs.nixlore.dev>
References: <78131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78131#pullrequestreview-540124808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
builder for '/nix/store/xpyzhkmc09zrghm6zl12w8hp8mdppcmm-tsduck-3.19-1520.drv' failed with exit code 2; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  build flags: SHELL=/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/bash NOPCSC=1 LDFLAGS_EXTRA=/nix/store/jdlxw7fpifh0zwp2ad98cy95fs7gxgm0-dtapi-2020.08.0/Lib/GCC5.1_CXX11_ABI1/DTAPI64.o
  ./dtapi-config.sh --url >LinuxSDK.version
  curl: (6) Could not resolve host: www.dektec.com
  curl: (6) Could not resolve host: www.dektec.com
  dtapi-config.sh: cannot locate LinuxSDK location from Dektec
  make[1]: *** [Makefile:71: geturl] Error 1
  make: *** [Makefile:58: default] Error 2
cannot build derivation '/nix/store/vh5sv9pd1wc8qywmagdy43515s9zkazx-env.drv': 1 dependencies couldn't be built
```
