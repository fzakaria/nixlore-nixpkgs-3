From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Wed, 11 Feb 2015 13:53:05 +0000
Message-ID: <6148.c73883685@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-73883685
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build completed with no errors. `checkPhase` failed, though

```
check flags: SHELL=/nix/store/gyf26bzshpjzv5vs1xlk1ykj9r6j6r5q-bash-4.3-p33/bin/bash SHELL=/nix/store/gyf26bzshpjzv5vs1xlk1ykj9r6j6r5q-bash-4.3-p33/bin/bash SHELL=/nix/store/gyf26bzshpjzv5vs1xlk1ykj9r6j6r5q-bash-4.3-p33/bin/bash  CFLAGS_FOR_BUILD=-F/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks CFLAGS_FOR_TARGET=-F/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks FLAGS_FOR_TARGET=-F/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/System/Library/Frameworks
make[1]: Entering directory `/Users/tel/tmp/gcc-4.8.4'
make[2]: Entering directory `/Users/tel/tmp/gcc-4.8.4/host-x86_64-apple-darwin14.1.0/fixincludes'
autogen -T ../.././fixincludes/check.tpl ../.././fixincludes/inclhack.def
/nix/store/gyf26bzshpjzv5vs1xlk1ykj9r6j6r5q-bash-4.3-p33/bin/bash: autogen: command not found
make[2]: *** [check] Error 127
make[2]: Leaving directory `/Users/tel/tmp/gcc-4.8.4/host-x86_64-apple-darwin14.1.0/fixincludes'
make[1]: *** [check-fixincludes] Error 2
make[1]: Leaving directory `/Users/tel/tmp/gcc-4.8.4'
make: *** [do-check] Error 2
```

Not sure if that matters.
