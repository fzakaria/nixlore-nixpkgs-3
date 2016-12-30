From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch: "failed to initialize update status ui, or create initial window"
Date: Fri, 30 Dec 2016 22:28:43 +0000
Message-ID: <21532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21532
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed steam, attempted to launch it, and recieved the following error:
```
Running Steam on nixos 17.03pre97896.d15c62a 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(0)
No protocol specified
No protocol specified
Assert( Assertion Failed: Could not open connection to X ):updateui_xwin.cpp:337

sh: /home/siddharthist/.local/share/Steam/steam_msg.sh: No such file or directory
Installing breakpad exception handler for appid(steam)/version(1.0)
crash_20161230222639_3.dmp[2343]: Uploading dump (out-of-process)
/tmp/dumps/crash_20161230222639_3.dmp
ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
[2016-12-30 22:26:39] Startup - updater built Nov 17 2015 12:33:46
updateui_xwin.cpp (337) : Assertion Failed: Could not open connection to X
main.cpp (514) : Assertion Failed: failed to initialize update status ui, or create initial window
```

### Steps to reproduce
 1. install steam
 2. run `steam`

## Technical details

* System: 17.03pre97896.d15c62a
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre97896.d15c62a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21532
