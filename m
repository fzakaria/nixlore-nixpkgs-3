From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.2 -> 2.2.3
Date: Wed, 08 Aug 2018 07:01:37 +0000
Message-ID: <44669.c411307221@nixpkgs.nixlore.dev>
In-Reply-To: <44669@nixpkgs.nixlore.dev>
References: <44669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44669#issuecomment-411307221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44669&attempt_id=6020d0e4-8000-45a5-977c-ac9a0b240ed1)

Attempted: urh

Partial log (click to expand)
```
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/c14n.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/xmlstring.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/xmlerror.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/chvalid.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/xmlreader.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/xmlexports.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/include/libxml/dict.h: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/libxml2-config.cmake.in: Cannot write: No space left on device
tar: qtwebengine-everywhere-src-5.11.1/src/3rdparty/chromium/third_party/libxml/src/runtest.c: Cannot write: No space left on device
error: unexpected end-of-file
```
