From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.3.4 -> 2.4.1
Date: Wed, 28 Feb 2018 02:38:04 +0000
Message-ID: <35940.c369101432@nixpkgs.nixlore.dev>
In-Reply-To: <35940@nixpkgs.nixlore.dev>
References: <35940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35940#issuecomment-369101432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35940&attempt_id=286d7dca-dd89-4d67-90f0-cebccea0f94f)

Partial log (click to expand)
```
/tmp/nix-build-openshot-qt-2.4.1.drv-0/source
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1/bin/openshot-qt
shrinking RPATHs of ELF executables and libraries in /nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1/lib  /nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1/bin 
patching script interpreter paths in /nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1
checking for references to /tmp/nix-build-openshot-qt-2.4.1.drv-0 in /nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1...
wrapping `/nix/store/v3kr4pyvqih44nkanbcs50574wz6gjcv-openshot-qt-2.4.1/bin/.openshot-qt-wrapped'...
```
