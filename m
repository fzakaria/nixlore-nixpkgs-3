From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser crashes for every page
Date: Sun, 24 Sep 2017 18:43:03 +0000
Message-ID: <29747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29747
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
tor-browser crashes for every page (use yahoo.com as an example). See screenshot.
![screenshot_20170924_203616](https://user-images.githubusercontent.com/30756411/30785552-7c4265c0-a168-11e7-9e59-68b5f600e5c5.png)

The following suspicious output is present:
```
###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0086,name=PBrowser::Msg_Destroy) Channel error: cannot send/recv

[Parent 7194] WARNING: waitpid failed pid:7261 errno:10: file /home/debian/build/tor-browser/ipc/chromium/src/base/process_util_posix.cc, line 268
```

### Steps to reproduce
Install tor-browser and visit yahoo.com

## Technical details

* System: 17.03.1853.b7e4857dd9 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29747
