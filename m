From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.50 -> 2.0.51
Date: Sun, 01 Apr 2018 15:43:58 +0000
Message-ID: <38271.c377795530@nixpkgs.nixlore.dev>
In-Reply-To: <38271@nixpkgs.nixlore.dev>
References: <38271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38271#issuecomment-377795530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38271&attempt_id=8575e9e3-a709-4ceb-b610-6cec13ddfac0)

Attempted: anki

Partial log (click to expand)
```
                                                                   ^
2 warnings generated.
clang++ -c -pipe -stdlib=libc++ -mmacosx-version-min=10.7 -g -fPIC -Wall -W -DQFORMINTERNAL_NAMESPACE -DQT_DESIGNER_STATIC -DQT_FORMBUILDER_NO_SCRIPT -DQT_DESIGNER -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQT_HAVE_MMX -DQT_HAVE_3DNOW -DQT_HAVE_SSE -DQT_HAVE_MMXEXT -DQT_HAVE_SSE2 -DQT_HAVE_SSE3 -DQT_HAVE_SSSE3 -DQT_HAVE_SSE4_1 -DQT_HAVE_SSE4_2 -DQT_HAVE_AVX -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/unsupported/macx-clang-libc++ -I. -I../../../../include/QtCore -I../../../../include/QtGui -I../../../../include/QtXml -I../../../../include -I../lib/uilib -I.moc/debug-static -F/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/lib -o .obj/debug-static/ui4.o ../lib/uilib/ui4.cpp
2 warnings generated.
clang++ -c -pipe -stdlib=libc++ -mmacosx-version-min=10.7 -O2 -fPIC -Wall -W -DQFORMINTERNAL_NAMESPACE -DQT_DESIGNER_STATIC -DQT_FORMBUILDER_NO_SCRIPT -DQT_DESIGNER -DQT_NO_DEBUG -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQT_HAVE_MMX -DQT_HAVE_3DNOW -DQT_HAVE_SSE -DQT_HAVE_MMXEXT -DQT_HAVE_SSE2 -DQT_HAVE_SSE3 -DQT_HAVE_SSSE3 -DQT_HAVE_SSE4_1 -DQT_HAVE_SSE4_2 -DQT_HAVE_AVX -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/unsupported/macx-clang-libc++ -I. -I../../../../include/QtCore -I../../../../include/QtGui -I../../../../include/QtXml -I../../../../include -I../lib/uilib -I.moc/release-static -F/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/lib -o .obj/release-static/ui4.o ../lib/uilib/ui4.cpp
building of '/nix/store/c85rz3c9pvkq69g2661jrwkhi6nb8kjw-qt-4.8.7.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/3s417761nzs89a4864mab3pk1rhfs8jw-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z8cwq1r7ln8in8dv39xsp56wvdvzi5k4-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8a3rki08vihfpm0cpw83h3fpijlhaq9b-anki-2.0.51.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8a3rki08vihfpm0cpw83h3fpijlhaq9b-anki-2.0.51.drv' failed
```
