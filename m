From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palemoon: install icons
Date: Sat, 13 Jan 2018 12:25:47 +0000
Message-ID: <33829.r88656492@nixpkgs.nixlore.dev>
In-Reply-To: <33829@nixpkgs.nixlore.dev>
References: <33829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33829#pullrequestreview-88656492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
29:15.88 /tmp/nix-build-palemoon-27.6.2.drv-0/palemoon-src/dom/media/MediaFormatReader.cpp:946:8: warning: variable 'needInput' set but not used [-Wunused-but-set-variable]
29:15.88    bool needInput = false;
29:15.88         ^
29:15.88 Warning: -Wunused-but-set-variable in /tmp/nix-build-palemoon-27.6.2.drv-0/palemoon-src/dom/media/MediaFormatReader.cpp: variable 'needOutput' set but not used
29:15.88 /tmp/nix-build-palemoon-27.6.2.drv-0/palemoon-src/dom/media/MediaFormatReader.cpp:947:8: warning: variable 'needOutput' set but not used [-Wunused-but-set-variable]
29:15.88    bool needOutput = false;
29:15.88         ^
29:16.61 UnifiedProtocols9.o
building of ‘/nix/store/y2lq3a2ijd1bzfjxy6hw4822g0kpm8g2-palemoon-27.6.2.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/y2lq3a2ijd1bzfjxy6hw4822g0kpm8g2-palemoon-27.6.2.drv’ failed
```
