From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_9: init
Date: Thu, 19 Sep 2019 20:14:00 +0000
Message-ID: <69115.c533291397@nixpkgs.nixlore.dev>
In-Reply-To: <69115@nixpkgs.nixlore.dev>
References: <69115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69115#issuecomment-533291397
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build clang_9 llvm_9 lld_9 lldb_9
@GrahamcOfBorg build pkgsMusl.clang_9 pkgsMusl.llvm_9 pkgsMusl.lld_9 pkgsMusl.lldb_9
@GrahamcOfBorg build tests.cc-wrapper-clang-9 tests.cc-wrapper-libcxx-9
@GrahamcOfBorg build pkgsMusl.tests.cc-wrapper-clang-9 pkgsMusl.tests.cc-wrapper-libcxx-9
#GoGoGadgetBorgBot
@GrahamcOfBorg botsnack :heart:
