From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable, wireshark: Fix documentation installation directory
Date: Tue, 24 Mar 2020 07:29:17 +0000
Message-ID: <83248.c603074116@nixpkgs.nixlore.dev>
In-Reply-To: <83248@nixpkgs.nixlore.dev>
References: <83248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83248#issuecomment-603074116
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cmake.org/cmake/help/v3.16/module/GNUInstallDirs.html says `CMAKE_INSTALL_DOCDIR` defaults to `DATAROOTDIR/doc/PROJECT_NAME`. Don't these projects set `project(NAME)` in their CMakeLists.txt files? Ping upstream?
