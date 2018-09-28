From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 14:20:48 +0000
Message-ID: <47442.c425451123@nixpkgs.nixlore.dev>
In-Reply-To: <47442@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#issuecomment-425451123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47442&attempt_id=9c3458ff-0846-470d-a973-47b911a68347)

Attempted: gmic_krita_qt

Partial log (click to expand)
```
CMake Error at CMakeLists.txt:83 (message):


  Version numbers of files 'gmic.h' (236) and 'CImg.h' (240) mismatch


-- Configuring incomplete, errors occurred!
See also "/build/gmic_qt/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/cnn327ijkasq6gidngbic7iiy24gjdfl-gmic_krita_qt-2.3.6.drv' failed with exit code 1
error: build of '/nix/store/cnn327ijkasq6gidngbic7iiy24gjdfl-gmic_krita_qt-2.3.6.drv' failed
```
