From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: games cannot find `libsteam_api.so` in root of game folder
Date: Wed, 09 May 2018 08:06:04 +0000
Message-ID: <40209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40209
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some games need the `libsteam_api.so` which is in the root of the game folder, but cannot find it. 

I currently work around this issue by manually creating in the game folder a wrapper for the executable, prepending `.` to `LD_LIBRARY_PATH`.

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40209
