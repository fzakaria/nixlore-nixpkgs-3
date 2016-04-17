From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-1.6 build fails on darwin
Date: Sun, 17 Apr 2016 00:55:07 +0000
Message-ID: <14771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14771
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Technical details
- System: OS X 10.10.5 / 10.9.5
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: master
## Log

```
building path(s) ‘/nix/store/scrj2012n61pdryclnd6lqa87mz463w8-go-1.6’
Finding dependencies for /System/Library/Frameworks/CoreFoundation.framework/CoreFoundation...
Finding dependencies for /usr/lib/libDiagnosticMessagesClient.dylib...
Finding dependencies for /usr/lib/libSystem.B.dylib...
Finding dependencies for /usr/lib/system/libsystem_malloc.dylib...
Finding dependencies for /usr/lib/system/libsystem_platform.dylib...
Finding dependencies for /usr/lib/system/libdyld.dylib...
Finding dependencies for /usr/lib/system/libsystem_c.dylib...
Finding dependencies for /usr/lib/system/libsystem_notify.dylib...
Finding dependencies for /usr/lib/system/libsystem_pthread.dylib...
Finding dependencies for /usr/lib/system/libsystem_kernel.dylib...
Finding dependencies for /usr/lib/system/libcompiler_rt.dylib...
Finding dependencies for /usr/lib/system/libunwind.dylib...
Finding dependencies for /usr/lib/system/libkeymgr.dylib...
Finding dependencies for /usr/lib/system/libsystem_m.dylib...
Finding dependencies for /usr/lib/system/libsystem_blocks.dylib...
Finding dependencies for /usr/lib/system/libxpc.dylib...
Finding dependencies for /usr/lib/system/libsystem_sandbox.dylib...
Finding dependencies for /usr/lib/system/libdispatch.dylib...
Finding dependencies for /usr/lib/libobjc.A.dylib...
Finding dependencies for /usr/lib/libc++abi.dylib...
Finding dependencies for /usr/lib/libauto.dylib...
Finding dependencies for /usr/lib/libc++.1.dylib...
Finding dependencies for /usr/lib/system/libmacho.dylib...
Finding dependencies for /usr/lib/system/libsystem_asl.dylib...
Finding dependencies for /usr/lib/system/libsystem_info.dylib...
Finding dependencies for /usr/lib/system/libsystem_dnssd.dylib...
Finding dependencies for /usr/lib/system/liblaunch.dylib...
Finding dependencies for /usr/lib/system/libsystem_network.dylib...
Finding dependencies for /usr/lib/system/libsystem_coretls.dylib...
Finding dependencies for /usr/lib/system/libcorecrypto.dylib...
Finding dependencies for /usr/lib/system/libcommonCrypto.dylib...
Finding dependencies for /usr/lib/system/libsystem_networkextension.dylib...
Finding dependencies for /usr/lib/system/libsystem_trace.dylib...
Finding dependencies for /usr/lib/system/libquarantine.dylib...
Finding dependencies for /usr/lib/system/libcopyfile.dylib...
Finding dependencies for /usr/lib/system/libunc.dylib...
Finding dependencies for /usr/lib/system/libsystem_stats.dylib...
Finding dependencies for /usr/lib/system/libsystem_configuration.dylib...
Finding dependencies for /usr/lib/system/libsystem_coreservices.dylib...
Finding dependencies for /usr/lib/system/libcache.dylib...
Finding dependencies for /usr/lib/system/libremovefile.dylib...
Finding dependencies for /usr/lib/system/libsystem_secinit.dylib...
Finding dependencies for /usr/lib/libicucore.A.dylib...
Finding dependencies for /usr/lib/libz.1.dylib...
Finding dependencies for /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation...
Finding dependencies for /System/Library/Frameworks/IOKit.framework/IOKit...
Finding dependencies for /usr/lib/libbsm.0.dylib...
Finding dependencies for /System/Library/Frameworks/IOKit.framework/Versions/A/IOKit...
Finding dependencies for /usr/lib/system/libkxld.dylib...
Finding dependencies for /System/Library/Frameworks/Security.framework/Security...
Finding dependencies for /System/Library/Frameworks/Security.framework/Versions/A/Security...
Finding dependencies for /usr/lib/libsqlite3.dylib...
Finding dependencies for /usr/lib/libOpenScriptingUtil.dylib...
Finding dependencies for /usr/lib/libxar.1.dylib...
Finding dependencies for /usr/lib/libbz2.1.0.dylib...
Finding dependencies for /usr/lib/libxml2.2.dylib...
Finding dependencies for /usr/lib/libpam.2.dylib...
Finding dependencies for /System/Library/Frameworks/CFNetwork.framework/CFNetwork...
Finding dependencies for /System/Library/Frameworks/SystemConfiguration.framework/Versions/A/SystemConfiguration...
Finding dependencies for /System/Library/Frameworks/CFNetwork.framework/Versions/A/CFNetwork...
Finding dependencies for /System/Library/Frameworks/CoreAudio.framework/CoreAudio...
Finding dependencies for /System/Library/Frameworks/CoreAudio.framework/Versions/A/CoreAudio...
Finding dependencies for /System/Library/Frameworks/CoreData.framework/CoreData...
Finding dependencies for /System/Library/Frameworks/CoreData.framework/Versions/A/CoreData...
Finding dependencies for /System/Library/Frameworks/Foundation.framework/Versions/C/Foundation...
Finding dependencies for /usr/lib/libextension.dylib...
Finding dependencies for /usr/lib/libarchive.2.dylib...
Finding dependencies for /usr/lib/liblzma.5.dylib...
Finding dependencies for /usr/lib/libCRFSuite.dylib...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/CoreServices...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/LaunchServices.framework/Versions/A/LaunchServices...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/CarbonCore...
Finding dependencies for /System/Library/Frameworks/NetFS.framework/Versions/A/NetFS...
Finding dependencies for /System/Library/Frameworks/DiskArbitration.framework/Versions/A/DiskArbitration...
Finding dependencies for /System/Library/PrivateFrameworks/NetAuth.framework/Versions/A/NetAuth...
Finding dependencies for /System/Library/PrivateFrameworks/login.framework/Versions/A/Frameworks/loginsupport.framework/Versions/A/loginsupport...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/OSServices.framework/Versions/A/OSServices...
Finding dependencies for /System/Library/Frameworks/OpenDirectory.framework/Versions/A/Frameworks/CFOpenDirectory.framework/Versions/A/CFOpenDirectory...
Finding dependencies for /System/Library/Frameworks/ServiceManagement.framework/Versions/A/ServiceManagement...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/Metadata.framework/Versions/A/Metadata...
Finding dependencies for /System/Library/PrivateFrameworks/TCC.framework/Versions/A/TCC...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/ApplicationServices...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/ColorSync.framework/Versions/A/ColorSync...
Finding dependencies for /System/Library/Frameworks/CoreGraphics.framework/Versions/A/CoreGraphics...
Finding dependencies for /System/Library/Frameworks/IOSurface.framework/Versions/A/IOSurface...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Accelerate...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/vecLib...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libvDSP.dylib...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vImage.framework/Versions/A/vImage...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libLAPACK.dylib...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libvMisc.dylib...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libLinearAlgebra.dylib...
Finding dependencies for /System/Library/PrivateFrameworks/MultitouchSupport.framework/Versions/A/MultitouchSupport...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/HIServices.framework/Versions/A/HIServices...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/ImageIO...
Finding dependencies for /System/Library/PrivateFrameworks/AppleJPEG.framework/Versions/A/AppleJPEG...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/Resources/libGIF.dylib...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/Resources/libJP2.dylib...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/Resources/libTIFF.dylib...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/Resources/libJPEG.dylib...
Finding dependencies for /System/Library/PrivateFrameworks/AppleVPA.framework/Versions/A/AppleVPA...
Finding dependencies for /System/Library/Frameworks/CoreVideo.framework/Versions/A/CoreVideo...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/OpenGL...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libGFXShared.dylib...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libGLImage.dylib...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libCVMSPluginSupport.dylib...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libCoreVMClient.dylib...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libGL.dylib...
Finding dependencies for /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libGLU.dylib...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/Resources/libPng.dylib...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/Versions/A/Resources/libRadiance.dylib...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/ATS.framework/Versions/A/ATS...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/ATS.framework/Versions/A/Resources/libFontParser.dylib...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/QD.framework/Versions/A/QD...
Finding dependencies for /System/Library/Frameworks/CoreText.framework/Versions/A/CoreText...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/ATS.framework/Versions/A/Resources/libFontRegistry.dylib...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/LangAnalysis.framework/Versions/A/LangAnalysis...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/PrintCore.framework/Versions/A/PrintCore...
Finding dependencies for /usr/lib/libcups.2.dylib...
Finding dependencies for /System/Library/Frameworks/GSS.framework/Versions/A/GSS...
Finding dependencies for /usr/lib/libheimdal-asn1.dylib...
Finding dependencies for /System/Library/PrivateFrameworks/CommonAuth.framework/Versions/A/CommonAuth...
Finding dependencies for /usr/lib/libresolv.9.dylib...
Finding dependencies for /System/Library/PrivateFrameworks/Heimdal.framework/Versions/A/Heimdal...
Finding dependencies for /System/Library/Frameworks/OpenDirectory.framework/Versions/A/OpenDirectory...
Finding dependencies for /System/Library/Frameworks/SecurityFoundation.framework/Versions/A/SecurityFoundation...
Finding dependencies for /System/Library/Frameworks/Kerberos.framework/Versions/A/Kerberos...
Finding dependencies for /usr/lib/libiconv.2.dylib...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/Versions/A/Frameworks/SpeechSynthesis.framework/Versions/A/SpeechSynthesis...
Finding dependencies for /System/Library/Frameworks/AudioToolbox.framework/Versions/A/AudioToolbox...
Finding dependencies for /System/Library/PrivateFrameworks/DataDetectorsCore.framework/Versions/A/DataDetectorsCore...
Finding dependencies for /usr/lib/libmecabra.dylib...
Finding dependencies for /usr/lib/libcmph.dylib...
Finding dependencies for /System/Library/PrivateFrameworks/LanguageModeling.framework/Versions/A/LanguageModeling...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/DictionaryServices.framework/Versions/A/DictionaryServices...
Finding dependencies for /usr/lib/libxslt.1.dylib...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/FSEvents.framework/Versions/A/FSEvents...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/AE.framework/Versions/A/AE...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/SearchKit.framework/Versions/A/SearchKit...
Finding dependencies for /usr/lib/liblangid.dylib...
Finding dependencies for /System/Library/Frameworks/DiskArbitration.framework/DiskArbitration...
Finding dependencies for /System/Library/Frameworks/NetFS.framework/NetFS...
Finding dependencies for /System/Library/Frameworks/OpenDirectory.framework/OpenDirectory...
Finding dependencies for /System/Library/Frameworks/ServiceManagement.framework/ServiceManagement...
Finding dependencies for /System/Library/Frameworks/CoreServices.framework/CoreServices...
Finding dependencies for /System/Library/Frameworks/SecurityFoundation.framework/SecurityFoundation...
Finding dependencies for /System/Library/Frameworks/CoreWLAN.framework/CoreWLAN...
Finding dependencies for /System/Library/Frameworks/CoreWLAN.framework/Versions/A/CoreWLAN...
Finding dependencies for /System/Library/PrivateFrameworks/CoreWiFi.framework/Versions/A/CoreWiFi...
Finding dependencies for /System/Library/Frameworks/IOBluetooth.framework/IOBluetooth...
Finding dependencies for /System/Library/Frameworks/IOBluetooth.framework/Versions/A/IOBluetooth...
Finding dependencies for /System/Library/Frameworks/AudioUnit.framework/Versions/A/AudioUnit...
Finding dependencies for /System/Library/Frameworks/CoreBluetooth.framework/Versions/A/CoreBluetooth...
Finding dependencies for /System/Library/Frameworks/Accelerate.framework/Accelerate...
Finding dependencies for /System/Library/Frameworks/IOSurface.framework/IOSurface...
Finding dependencies for /System/Library/Frameworks/SystemConfiguration.framework/SystemConfiguration...
Finding dependencies for /System/Library/Frameworks/CoreGraphics.framework/CoreGraphics...
Finding dependencies for /System/Library/Frameworks/CoreText.framework/CoreText...
Finding dependencies for /System/Library/Frameworks/ImageIO.framework/ImageIO...
Finding dependencies for /System/Library/Frameworks/ApplicationServices.framework/ApplicationServices...
Finding dependencies for /System/Library/Frameworks/Foundation.framework/Foundation...
Finding dependencies for /dev/zero...
Finding dependencies for /dev/random...
Finding dependencies for /dev/urandom...
Finding dependencies for /bin/sh...
Finding dependencies for /usr/lib/libncurses.5.4.dylib...
unpacking sources
unpacking source archive /nix/store/q0z7nypps7wqhh21awg1h97wpjdldpbp-go1.6.tar.gz
source root is go-go1.6
setting SOURCE_DATE_EPOCH to timestamp 1455738827 of file go-go1.6/test/zerodivide.go
patching sources
patching script interpreter paths in ./
./doc/articles/wiki/test.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./doc/codewalk/run: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./lib/time/update.bash: interpreter directive changed from "/bin/sh" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/sh  "
./misc/arm/a: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./misc/benchcmp: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./misc/cgo/errors/test.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./misc/cgo/testcarchive/test.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./misc/cgo/testcshared/test.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./misc/cgo/testgodefs/test.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./misc/cgo/testsanitizers/test.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./misc/git/pre-commit: interpreter directive changed from "/bin/sh" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/sh  "
./misc/ios/clangwrap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/sh  "
./misc/nacl/go_nacl_386_exec: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./misc/nacl/go_nacl_amd64p32_exec: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./misc/nacl/go_nacl_arm_exec: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./src/all.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/androidtest.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/bootstrap.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/buildall.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/clean.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/cmd/compile/internal/big/vendor.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/cmd/dist/mkdeps.bash: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./src/cmd/go/mkalldocs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./src/cmd/go/testdata/failssh/ssh: interpreter directive changed from "/bin/sh" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/sh  "
./src/iostest.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/make.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/nacltest.bash: interpreter directive changed from "/bin/bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash  "
./src/net/http/cgi/testdata/test.cgi: interpreter directive changed from "/usr/bin/perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl  "
./src/race.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/regexp/syntax/make_perl_groups.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl  "
./src/run.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/syscall/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/syscall/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/bash "
./src/syscall/mksyscall.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksyscall_solaris.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysctl_openbsd.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_darwin.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_dragonfly.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_freebsd.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_linux.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_netbsd.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_openbsd.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
./src/syscall/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/sh  "
./test/errchk: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/w50bd3z7rf2plrn9x1jc61iqm9mgarzv-perl-5.22.1/bin/perl "
applying patch /nix/store/279xr9ckma2n2wv1xxfrz90bd45p00b8-remove-tools-1.5.patch
patching file src/cmd/go/pkg.go
Hunk #1 succeeded at 711 (offset 33 lines).
patching file src/go/build/build.go
Hunk #1 succeeded at 1504 (offset 116 lines).
patching file src/runtime/extern.go
Hunk #1 succeeded at 218 with fuzz 1 (offset 24 lines).
applying patch /nix/store/58k6nfn84fw90r34mji9cll139pj7df0-1439158120742e5f41825de90a76b680da64bf76.patch
patching file src/runtime/os_linux_386.go
patching file src/runtime/rt0_linux_386.s
patching file src/runtime/runtime1.go
patching file src/runtime/signal_386.go
patching file src/runtime/sys_linux_386.s
patching file src/syscall/asm_linux_386.s
applying patch /nix/store/gj7k3ibaff92gm0xcb45dswfsra0i0ng-strip.patch
patching file src/cmd/go/build.go
Hunk #1 succeeded at 2469 (offset 159 lines).
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
Building
##### Building Go bootstrap tool.
cmd/dist

##### Building Go toolchain using /nix/store/p3kk9nkgfwzyf2f5x38d9i8kjw5hjmll-go-bootstrap/share/go.
bootstrap/internal/obj
bootstrap/asm/internal/flags
bootstrap/compile/internal/big
bootstrap/internal/gcprog
bootstrap/internal/obj/arm
bootstrap/internal/obj/arm64
bootstrap/internal/obj/mips
bootstrap/internal/obj/ppc64
bootstrap/internal/obj/x86
bootstrap/asm/internal/lex
bootstrap/link/internal/ld
bootstrap/compile/internal/gc
bootstrap/asm/internal/arch
bootstrap/asm/internal/asm
bootstrap/asm
bootstrap/link/internal/amd64
bootstrap/link/internal/arm
bootstrap/link/internal/arm64
bootstrap/link/internal/mips64
bootstrap/link/internal/ppc64
bootstrap/link/internal/x86
bootstrap/link
bootstrap/compile/internal/amd64
bootstrap/compile/internal/arm
bootstrap/compile/internal/arm64
bootstrap/compile/internal/mips64
bootstrap/compile/internal/ppc64
bootstrap/compile/internal/x86
bootstrap/compile

##### Building go_bootstrap for host, darwin/amd64.
runtime/internal/sys
runtime/internal/atomic
runtime
encoding
errors
internal/race
math
sort
sync/atomic
unicode
unicode/utf16
unicode/utf8
sync
container/heap
internal/singleflight
io
syscall
hash
hash/adler32
bytes
strings
strconv
path
bufio
internal/syscall/windows
internal/syscall/windows/registry
time
reflect
encoding/base64
crypto
regexp/syntax
crypto/sha1
os
regexp
encoding/binary
fmt
os/signal
path/filepath
io/ioutil
os/exec
flag
go/token
log
net/url
text/template/parse
compress/flate
encoding/json
debug/dwarf
go/scanner
go/ast
compress/zlib
debug/macho
debug/elf
text/template
go/parser
go/doc
go/build
cmd/go

##### Building packages and commands for darwin/amd64.
runtime/internal/sys
runtime/internal/atomic
runtime
errors
internal/race
sync/atomic
unicode
unicode/utf8
math
sort
container/list
container/ring
crypto/subtle
encoding
unicode/utf16
sync
image/color
runtime/race
cmd/vet/internal/whitelist
container/heap
io
syscall
internal/singleflight
image/color/palette
crypto/cipher
hash
runtime/trace
hash/adler32
hash/crc32
crypto/hmac
hash/crc64
hash/fnv
bytes
strings
bufio
text/tabwriter
strconv
math/rand
math/cmplx
path
html
time
compress/bzip2
reflect
regexp/syntax
crypto
crypto/aes
crypto/rc4
encoding/base64
encoding/ascii85
crypto/sha512
crypto/md5
crypto/sha1
crypto/sha256
encoding/pem
encoding/base32
image
os
image/internal/imageutil
image/draw
image/jpeg
regexp
runtime/debug
os/signal
path/filepath
io/ioutil
os/exec
cmd/pprof/internal/svg
encoding/binary
fmt
crypto/des
index/suffixarray
flag
log
cmd/internal/unvendor/golang.org/x/arch/arm/armasm
cmd/internal/unvendor/golang.org/x/arch/x86/x86asm
compress/flate
debug/dwarf
debug/gosym
debug/plan9obj
archive/tar
compress/lzw
math/big
encoding/hex
cmd/internal/obj
go/token
go/scanner
compress/zlib
archive/zip
compress/gzip
go/ast
database/sql/driver
encoding/csv
encoding/gob
debug/elf
debug/macho
debug/pe
database/sql
cmd/internal/goobj
encoding/json
encoding/xml
internal/golang.org/x/net/http2/hpack
mime
crypto/dsa
crypto/elliptic
encoding/asn1
crypto/rand
cmd/internal/objfile
go/parser
crypto/rsa
go/printer
mime/quotedprintable
net/http/internal
net/url
text/template/parse
go/constant
crypto/ecdsa
crypto/x509/pkix
text/scanner
image/gif
image/png
runtime/pprof
cmd/addr2line
internal/trace
net/internal/socktest
testing
go/types
testing/iotest
testing/quick
cmd/internal/obj/arm
cmd/internal/obj/arm64
cmd/cgo
go/format
internal/testenv
text/template
cmd/internal/obj/mips
cmd/internal/obj/ppc64
cmd/internal/obj/x86
cmd/asm/internal/flags
cmd/asm/internal/lex
go/doc
html/template
cmd/compile/internal/big
cmd/internal/gcprog
cmd/dist
cmd/fix
go/build
cmd/asm/internal/arch
cmd/gofmt
cmd/asm/internal/asm
cmd/cover
cmd/compile/internal/gc
cmd/asm
go/internal/gccgoimporter
go/internal/gcimporter
cmd/api
runtime/cgo
cmd/doc
go/importer
cmd/link/internal/ld
cmd/nm
cmd/objdump
cmd/pack
cmd/pprof/internal/profile
cmd/pprof/internal/tempfile
cmd/vet
cmd/yacc
cmd/pprof/internal/plugin
cmd/pprof/internal/symbolz
cmd/pprof/internal/report
cmd/pprof/internal/symbolizer
# runtime/cgo
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
net
os/user
cmd/pprof/internal/commands
cmd/pprof/internal/driver
cmd/link/internal/amd64
cmd/link/internal/arm
# os/user
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
cmd/link/internal/arm64
cmd/link/internal/mips64
cmd/link/internal/ppc64
cmd/link/internal/x86
cmd/link
# net
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
net/textproto
crypto/x509
log/syslog
net/mail
mime/multipart
cmd/compile/internal/amd64
cmd/compile/internal/arm
cmd/compile/internal/arm64
cmd/compile/internal/mips64
cmd/compile/internal/ppc64
cmd/compile/internal/x86
cmd/compile
# crypto/x509
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
crypto/tls
net/http
net/smtp
expvar
net/http/cookiejar
net/http/cgi
net/http/httptest
net/http/httputil
net/http/pprof
net/rpc
cmd/go
cmd/pprof/internal/fetch
cmd/trace
cmd/pprof
net/http/fcgi
net/rpc/jsonrpc


##### Testing packages.
ok      archive/tar 0.093s
ok      archive/zip 0.144s
ok      bufio   0.152s
ok      bytes   0.116s
ok      compress/bzip2  0.175s
ok      compress/flate  0.242s
ok      compress/gzip   0.027s
ok      compress/lzw    0.052s
ok      compress/zlib   0.078s
ok      container/heap  0.014s
ok      container/list  0.013s
ok      container/ring  0.024s
ok      crypto/aes  0.040s
ok      crypto/cipher   0.015s
ok      crypto/des  0.023s
ok      crypto/dsa  0.016s
ok      crypto/ecdsa    0.069s
ok      crypto/elliptic 0.089s
ok      crypto/hmac 0.014s
ok      crypto/md5  0.016s
ok      crypto/rand 0.046s
ok      crypto/rc4  0.241s
ok      crypto/rsa  0.197s
ok      crypto/sha1 0.042s
ok      crypto/sha256   0.015s
ok      crypto/sha512   0.015s
ok      crypto/subtle   0.016s
# crypto/x509
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
ok      crypto/tls  1.869s
ok      crypto/x509 2.923s
ok      database/sql    0.065s
ok      database/sql/driver 0.013s
ok      debug/dwarf 0.024s
ok      debug/elf   0.039s
ok      debug/gosym 0.477s
ok      debug/macho 0.075s
ok      debug/pe    0.032s
ok      debug/plan9obj  0.028s
ok      encoding/ascii85    0.173s
ok      encoding/asn1   0.116s
ok      encoding/base32 0.015s
ok      encoding/base64 0.014s
ok      encoding/binary 0.108s
ok      encoding/csv    0.016s
ok      encoding/gob    0.079s
ok      encoding/hex    0.025s
ok      encoding/json   0.301s
ok      encoding/pem    0.028s
ok      encoding/xml    0.026s
ok      errors  0.024s
ok      expvar  0.022s
ok      flag    0.029s
ok      fmt 0.441s
ok      go/ast  0.018s
ok      go/build    1.013s
ok      go/constant 0.025s
ok      go/doc  0.079s
ok      go/format   0.023s
ok      go/internal/gccgoimporter   0.032s
ok      go/internal/gcimporter  0.485s
ok      go/parser   0.078s
ok      go/printer  0.671s
ok      go/scanner  0.023s
ok      go/token    0.044s
ok      go/types    0.951s
ok      hash/adler32    0.019s
ok      hash/crc32  0.014s
ok      hash/crc64  0.013s
ok      hash/fnv    0.013s
ok      html    0.015s
ok      html/template   0.057s
ok      image   0.189s
ok      image/color 0.213s
ok      image/draw  0.112s
ok      image/gif   0.121s
ok      image/jpeg  0.360s
ok      image/png   0.069s
ok      index/suffixarray   0.023s
ok      internal/golang.org/x/net/http2/hpack   0.017s
ok      internal/singleflight   0.023s
ok      internal/trace  0.088s
ok      io  0.031s
ok      io/ioutil   0.068s
ok      log 0.020s
ok      log/syslog  2.071s
ok      math    0.032s
# net
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
ok      math/big    0.505s
ok      math/cmplx  0.013s
ok      math/rand   0.100s
ok      mime    0.025s
ok      mime/multipart  0.526s
ok      mime/quotedprintable    0.223s
ok      net 4.136s
# os/user
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
ok      net/http    10.955s
ok      net/http/cgi    1.440s
ok      net/http/cookiejar  0.140s
ok      net/http/fcgi   0.091s
ok      net/http/httptest   0.073s
ok      net/http/httputil   0.168s
ok      net/http/internal   0.013s
ok      net/internal/socktest   0.196s
ok      net/mail    0.019s
ok      net/rpc 0.134s
ok      net/rpc/jsonrpc 0.130s
ok      net/smtp    0.196s
ok      net/textproto   0.054s
ok      net/url 0.089s
ok      os  0.714s
ok      os/exec 0.653s
ok      os/signal   1.721s
ok      os/user 0.016s
ok      path    0.071s
ok      path/filepath   0.080s
ok      reflect 0.226s
ok      regexp  0.570s
ok      regexp/syntax   0.982s
--- FAIL: TestDwarfAranges (0.96s)
    runtime-lldb_test.go:218: Missing aranges section
FAIL
FAIL    runtime 31.754s
ok      runtime/debug   0.325s
ok      runtime/internal/atomic 0.326s
ok      runtime/pprof   14.861s
ok      runtime/trace   4.852s
ok      sort    0.232s
ok      strconv 1.758s
ok      strings 0.414s
ok      sync    0.258s
ok      sync/atomic 1.804s
ok      syscall 0.105s
ok      testing 1.911s
ok      testing/quick   0.152s
ok      text/scanner    0.017s
ok      text/tabwriter  0.019s
ok      text/template   0.459s
ok      text/template/parse 0.062s
ok      time    3.294s
ok      unicode 0.015s
ok      unicode/utf16   0.013s
ok      unicode/utf8    0.125s
ok      cmd/addr2line   8.359s
ok      cmd/api 0.555s
ok      cmd/asm/internal/asm    0.753s
ok      cmd/asm/internal/lex    0.191s
ok      cmd/compile/internal/big    1.199s
ok      cmd/compile/internal/gc 0.882s
ok      cmd/cover   7.106s
ok      cmd/doc 0.085s
ok      cmd/fix 0.190s
ok      cmd/go  66.027s
ok      cmd/gofmt   0.145s
ok      cmd/internal/goobj  0.013s
ok      cmd/internal/obj    0.013s
ok      cmd/internal/obj/x86    0.012s
ok      cmd/internal/unvendor/golang.org/x/arch/arm/armasm  0.027s
ok      cmd/internal/unvendor/golang.org/x/arch/x86/x86asm  0.314s
ok      cmd/nm  5.357s
ok      cmd/objdump 4.213s
ok      cmd/pack    4.757s
ok      cmd/pprof/internal/profile  0.014s
ok      cmd/vet 8.726s
2016/04/16 22:33:45 Failed: exit status 1
builder for ‘/nix/store/mg30i8ar6pn4n3x06q49dns681w9gw7f-go-1.6.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14771
