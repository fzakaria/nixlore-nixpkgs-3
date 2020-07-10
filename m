From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson support for clang broken
Date: Fri, 10 Jul 2020 06:27:04 +0000
Message-ID: <39936.c656507384@nixpkgs.nixlore.dev>
In-Reply-To: <39936@nixpkgs.nixlore.dev>
References: <39936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39936#issuecomment-656507384
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to use `overrideCC stdenv llvmPackages_10.lldClang` as my stdenv still.
meson gives me this:
```
Using 'CC_FOR_BUILD' from environment with value: 'gcc'
Using 'AR_FOR_BUILD' from environment with value: 'ar'
Using 'CXX_FOR_BUILD' from environment with value: 'g++'

meson.build:21:0: ERROR: Compiler g++ can not compile programs.
```
