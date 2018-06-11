From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Mon, 11 Jun 2018 21:16:15 +0000
Message-ID: <33060.c396389950@nixpkgs.nixlore.dev>
In-Reply-To: <33060@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#issuecomment-396389950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33060&attempt_id=7c411c77-07a1-445c-b2d8-29559d2c0949)

Attempted: vimPlugins.color_coded

Partial log (click to expand)
```
      color_coded::clang::source_range(color_coded::clang::translation_unit const&) in main.cpp.o
  "_clang_parseTranslationUnit", referenced from:
      color_coded::clang::compile(color_coded::conf::args_view, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in main.cpp.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/color_coded_config_test.dir/build.make:128: color_coded_config_test] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/color_coded_config_test.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/lfc2vbh1l9qhcnfm57a60cy10jiagxxy-vimplugin-color_coded-2017-10-30.drv' failed with exit code 2
error: build of '/nix/store/lfc2vbh1l9qhcnfm57a60cy10jiagxxy-vimplugin-color_coded-2017-10-30.drv' failed
```
