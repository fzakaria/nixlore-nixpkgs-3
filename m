From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init mandoc at 1.13.4 & replace groff with it in libedit and bsdbuild
Date: Thu, 15 Sep 2016 04:42:33 +0000
Message-ID: <18619.c247233339@nixpkgs.nixlore.dev>
In-Reply-To: <18619@nixpkgs.nixlore.dev>
References: <18619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18619#issuecomment-247233339
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
make[1]: *** [Javadoc.gmk:718: /tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/build/linux-x86_64-normal-server-release/docs/jre/api/security/jaas/spec/index.html] Killed
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [Javadoc.gmk:569: /tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/build/linux-x86_64-normal-server-release/docs/jre/api/plugin/dom/index.html] Killed
make[1]: *** [Javadoc.gmk:1240: /tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/build/linux-x86_64-normal-server-release/docs/jre/api/accessibility/jaccess/spec/index.html] Killed
make[1]: *** [Javadoc.gmk:983: /tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/build/linux-x86_64-normal-server-release/docs/jdk/api/attach/spec/index.html] Killed
make[1]: *** [Javadoc.gmk:1139: /tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/build/linux-x86_64-normal-server-release/docs/jdk/api/nashorn/index.html] Killed
make[1]: *** [Javadoc.gmk:1085: /tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/build/linux-x86_64-normal-server-release/docs/jdk/api/javac/tree/index.html] Killed
/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/jdk/src/share/classes/com/sun/jdi/InterfaceType.java:193: warning - Tag @link: can't find INVOKE_SINGLE_THREADED in com.sun.jdi.InterfaceType
/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/jdk/src/share/classes/com/sun/management/HotSpotDiagnosticMXBean.java:52: warning - Tag @see: reference not found: ManagementFactory#getPlatformMXBeans(Class)
1 warning
1 warning
make: *** [/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00//make/Main.gmk:160: docs-only] Error 2
builder for â€˜/nix/store/qg9vf4w119xw7rmjd7sxapjmqhynxr5k-openjdk-8u122b00.drvâ€™ failed with exit code 2
```

Priceless irony :)
