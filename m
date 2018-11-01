From: "myguidingstar" <myguidingstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidsdk: Re-add emulator
Date: Thu, 01 Nov 2018 10:53:48 +0000
Message-ID: <49515.c435004788@nixpkgs.nixlore.dev>
In-Reply-To: <49515@nixpkgs.nixlore.dev>
References: <49515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49515#issuecomment-435004788
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clefru I got this error when trying to launch `emulator`:
```
[140623058774912]:ERROR:android/android-emu/android/qt/qt_setup.cpp:28:Qt library not found at /nix/store/ks3zbnxm0kaq1js6cdzxi1ji3q52h6r7-android-sdk-26.1.1/emulator/lib64/qt/lib
Could not launch '/nix/store/ks3zbnxm0kaq1js6cdzxi1ji3q52h6r7-android-sdk-26.1.1/emulator/qemu/linux-x86_64/qemu-system-x86_64': No such file or directory
```
