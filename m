From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.0 -> 1.1
Date: Sat, 04 Aug 2018 21:58:37 +0000
Message-ID: <44474.c410480136@nixpkgs.nixlore.dev>
In-Reply-To: <44474@nixpkgs.nixlore.dev>
References: <44474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44474#issuecomment-410480136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44474&attempt_id=40074841-f38e-4363-a3cf-e7135c618522)

Attempted: renderdoc

Partial log (click to expand)
```
compiling ../../qrenderdoc/Windows/TimelineBar.cpp
compiling ../../qrenderdoc/Windows/Dialogs/SettingsDialog.cpp
compiling ../../qrenderdoc/Widgets/OrderedListEditor.cpp
compiling ../../qrenderdoc/Widgets/Extended/RDTableWidget.cpp
compiling ../../qrenderdoc/Windows/Dialogs/SuggestRemoteDialog.cpp
compiling ../../qrenderdoc/Windows/Dialogs/VirtualFileDialog.cpp
compiling ../../qrenderdoc/Windows/Dialogs/RemoteManager.cpp
compiling ../../qrenderdoc/Windows/PixelHistoryView.cpp
building of '/nix/store/36l8zbpynb2za3q0566az0f23jap1qvr-renderdoc-1.1.drv' timed out after 3600 seconds
error: build of '/nix/store/36l8zbpynb2za3q0566az0f23jap1qvr-renderdoc-1.1.drv' failed
```
