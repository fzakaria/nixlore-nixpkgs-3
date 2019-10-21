From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Build applespi driver into the kernel
Date: Mon, 21 Oct 2019 15:56:49 +0000
Message-ID: <71552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71552
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since version 5.3 the linux kernel gained support for keyboards and trackpads in newer Apple hardware – see e.g. [phoronix](https://www.phoronix.com/scan.php?page=news_item&px=Linux-5.3-MacBook-Key-Trackpads).

I suggest building the `applespi` driver as a module (setting `CONFIG_KEYBOARD_APPLESPI`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71552
