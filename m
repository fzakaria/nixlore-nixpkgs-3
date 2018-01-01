From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Mon, 01 Jan 2018 22:29:25 +0000
Message-ID: <33297.r86070678@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#pullrequestreview-86070678
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
/nix/store/cmgjkmgri309v29jxfdfzwzk8i79514y-apple-framework-Foundation/Library/Frameworks/Foundation.framework/Headers/NSPortCoder.h:18:1: warning: method has no return type specified; defaults to 'id' [-Wmissing-method-return-type]
+ portCoderWithReceivePort:(NSPort *)rcvPort sendPort:(NSPort *)sndPort components:(NSArray *)comps NS_DEPRECATED(10_0, 10_7, 2_0, NA);
^
  (id)
qcorewlanengine.mm:290:5: error: type arguments cannot be applied to non-parameterized class 'NSArray'
    NSArray<NSString *> *wifiInterfaces = [CWWiFiClient interfaceNames];
    ^      ~~~~~~~~~~~~
qcorewlanengine.mm:605:5: error: type arguments cannot be applied to non-parameterized class 'NSArray'
    NSArray<NSString *> *wifiInterfaces = [CWWiFiClient interfaceNames];
    ^      ~~~~~~~~~~~~
4 warnings and 2 errors generated.
make[4]: *** [Makefile:2068: .obj/qcorewlanengine.o] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src/plugins/bearer/corewlan'
make[3]: *** [Makefile:46: sub-corewlan-make_first] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src/plugins/bearer'
make[2]: *** [Makefile:78: sub-bearer-make_first] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src/plugins'
make[1]: *** [Makefile:722: sub-plugins-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtbase-5.10.0.drv-0/qtbase-everywhere-src-5.10.0/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
```
