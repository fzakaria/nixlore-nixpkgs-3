From: "myguidingstar" <myguidingstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update android sdk, add license config option and selectable build tools
Date: Thu, 01 Nov 2018 10:28:31 +0000
Message-ID: <48848.c434998756@nixpkgs.nixlore.dev>
In-Reply-To: <48848@nixpkgs.nixlore.dev>
References: <48848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48848#issuecomment-434998756
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got this error when trying to run `emulator`:

```
[140623058774912]:ERROR:android/android-emu/android/qt/qt_setup.cpp:28:Qt library not found at /nix/store/ks3zbnxm0kaq1js6cdzxi1ji3q52h6r7-android-sdk-26.1.1/emulator/lib64/qt/lib
Could not launch '/nix/store/ks3zbnxm0kaq1js6cdzxi1ji3q52h6r7-android-sdk-26.1.1/emulator/qemu/linux-x86_64/qemu-system-x86_64': No such file or directory
```
