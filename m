From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox not fit for use
Date: Sat, 11 Oct 2014 17:59:37 +0000
Message-ID: <4474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4474
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[12318] ###!!! ABORT: Aborting on channel error.: file /tmp/nix-build-firefox-32.0.3.drv-0/mozilla-release/ipc/glue/MessageChannel.cpp, line 1532
[12318] ###!!! ABORT: Aborting on channel error.: file /tmp/nix-build-firefox-32.0.3.drv-0/mozilla-release/ipc/glue/MessageChannel.cpp, line 1532
zsh: segmentation fault (core dumped)  ./firefox

It is this bug: https://bugzilla.mozilla.org/show_bug.cgi?id=1051567

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4474
