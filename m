From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Meson/ninja setup hooks
Date: Tue, 22 Aug 2017 07:31:42 +0000
Message-ID: <28444.c323943442@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-323943442
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint, I'm going to try building those packages.

 - [x] pitivi/gst-transcoder: does not have configure/build commands as the repository includes a configure script. Should work just fine with the setup hooks here though (I'll check that)
 - [ ] i-score: cmake/ninja, has obsolete preBuild - doesn't build because of some unrelated cmake error
 - [x] ao: cmake/ninja, has obsolete buildPhase
 - [x] llpp: custom build/install
 - [x] chromium/vivaldi: custom build/install
 - [x] lean2: will check, ninja appears to be a runtime dependency and not used for the build
 - [x] swift: custom build/install
 - [x] jamomacore: already fixed
 - [x] qtwebengine: not sure, will have to try building
 - [x] xcbuild: will check, ninja appears to be a runtime dependency
 - [x] swift-corefoundation: custom build/install
 - [x] fcitx-mozc/ibus-mozc: custom build/install
 - [x] illum: has obsolete buildPhase
