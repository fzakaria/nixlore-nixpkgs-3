From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: Is adb really governed by the android sdk license?
Date: Fri, 04 Jan 2019 14:12:45 +0000
Message-ID: <53403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53403
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting programs.adb.enable = true atm requires accepting the android sdk license.
Is that really necessary?
At least the code at `https://android.googlesource.com/platform/system/adb/`
appears to be under the apache license.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53403
