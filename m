From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] R,rPackages: R 4.6.1 -> 4.6.2 and bump CRAN/BioC
Date: Wed, 16 Dec 2026 23:48:34 +0000
Message-ID: <598093.c7789627917@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093#issuecomment-7789627917
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598093`
Commit: `2d9533a74cb0fa85219e619d579f1a162de74eef`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.bin.rscript
- tests.writers.simple.rscript
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  ❌ 1 package failed to build:

- yap

  ✅ 47 packages built:

- jags
- R
- ark
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- breseq
- arf
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- postgresql15Packages.plr
- python313Packages.rchitect
- git-unroll
- python313Packages.rpy2-rinterface
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- python313Packages.rpy2-robjects
- python313Packages.rpy2
- resorter
- radian
- macaulay2
- golden-cheetah-bin
- dataspell
- python314Packages.cnvkit
- jupyter-all
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- python313Packages.cnvkit
- spip
- sageWithDoc
- python314Packages.otter-grader
- quarto
- vscode-extensions.reditorsupport.r
- jasp-desktop
- pyspread
- rstudioServerWrapper
- vimPlugins.macaulay2
- tests.pkg-config.defaultPkgConfigPackages.libR
- diffoscope
- sage
- rstudio-server
- rstudioWrapper
- python313Packages.otter-grader
- rstudio

---

yap
<pre>/build/source/include/YapUTF8.h: At top level:
/build/source/include/YapUTF8.h:27:20: error: operator &#x27;==&#x27; has no left operand
   27 | #if SIZEOF_WCHAR_T == 2
      |                    ^~
In file included from /build/source/H/YapText.h:143,
                 from /build/source/H/Yap.h:833:
/build/source/include/YapUTF8.h: At top level:
/build/source/include/YapUTF8.h:27:20: error: operator &#x27;==&#x27; has no left operand
   27 | #if SIZEOF_WCHAR_T == 2
      |                    ^~
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:362: os/CMakeFiles/libYAPOs.dir/writeterm.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:306: os/CMakeFiles/libYAPOs.dir/sockets.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:292: os/CMakeFiles/libYAPOs.dir/sig.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:348: os/CMakeFiles/libYAPOs.dir/time.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:334: os/CMakeFiles/libYAPOs.dir/sysbits.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:320: os/CMakeFiles/libYAPOs.dir/streams.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:376: os/CMakeFiles/libYAPOs.dir/ypsocks.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1056: os/CMakeFiles/libYAPOs.dir/all] Error 2
[ 26%] Built target utf8proc
make: *** [Makefile:159: all] Error 2</pre>
