From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 14:22:36 +0000
Message-ID: <47442.c425451704@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425451704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=a736dee2-79c2-41ff-9ece-52568dd44111)

Attempted: gmic_krita_qt

Partial log (click to expand)
```
CMake Error at CMakeLists.txt:83 (message):


  Version numbers of files 'gmic.h' (236) and 'CImg.h' (240) mismatch


-- Configuring incomplete, errors occurred!
See also "/build/gmic_qt/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/39v9nmcxs7s9ci143gqhylsrggq0jdrr-gmic_krita_qt-2.3.6.drv' failed with exit code 1
error: build of '/nix/store/39v9nmcxs7s9ci143gqhylsrggq0jdrr-gmic_krita_qt-2.3.6.drv' failed
```
