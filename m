From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: Fixes modules src being subtly broken.
Date: Tue, 11 Sep 2018 02:24:45 +0000
Message-ID: <46383.c420124722@nixpkgs.nixlore.dev>
In-Reply-To: <46383@nixpkgs.nixlore.dev>
References: <46383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46383#issuecomment-420124722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46383&attempt_id=9f090d8b-9929-41b3-b110-fa267f4772e9)

Attempted: qt59.qtwebkit, qt56.qtwebkit, qt511.qtwebkit

Partial log (click to expand)
```
[ 40%] Generating ../../DerivedSources/WebCore/JSSVGZoomAndPan.cpp, ../../DerivedSources/WebCore/JSSVGZoomAndPan.h
[ 40%] Generating ../../DerivedSources/WebCore/JSSVGZoomEvent.cpp, ../../DerivedSources/WebCore/JSSVGZoomEvent.h
[ 40%] Linking CXX executable ../../../bin/testair
[ 40%] Built target testair
[ 40%] Linking CXX executable ../../../bin/testb3
[ 40%] Built target testb3
[ 40%] Linking CXX executable ../../../bin/jsc
[ 40%] Built target jsc
building of '/nix/store/w2mi5hdppz7wn93gc066x6ddclfpdwxa-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
error: build of '/nix/store/gz88i2yypgx497lj2l3pa8rrxnfw1m4s-qtwebkit-5.6.3.drv', '/nix/store/lfxliwyvabdgir1bib0mrsf99jvv2220-qtwebkit-5.9.1.drv', '/nix/store/w2mi5hdppz7wn93gc066x6ddclfpdwxa-qtwebkit-5.212-alpha-01-26-2018.drv' failed
```
