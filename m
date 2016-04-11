From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxml: darwin compatibility
Date: Mon, 11 Apr 2016 21:22:33 +0000
Message-ID: <14375.c208568413@nixpkgs.nixlore.dev>
In-Reply-To: <14375@nixpkgs.nixlore.dev>
References: <14375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14375#issuecomment-208568413
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis error looks legit:

> tinystr.cpp:(.text+0x50): undefined reference to `operator delete[](void*)'
> tinystr.o:(.eh_frame+0x177): undefined reference to`__gxx_personality_v0'
> /nix/store/p5lg3yqr8asx3s2bcak9w1qqfwn71h3w-binutils-2.26/bin/ld: xmltest: hidden symbol `__dso_handle' isn't defined
> /nix/store/p5lg3yqr8asx3s2bcak9w1qqfwn71h3w-binutils-2.26/bin/ld: final link failed: Bad value
> Makefile:105: recipe for target 'xmltest' failed
> make: **\* [xmltest] Error 1
> builder for ‘/nix/store/cs07p8yqscwapbdbdzj2vpd0bxxar738-tinyxml-2.6.2.drv’ failed with exit code 2
