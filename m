From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cb2bib: 1.9.7 -> 1.9.8
Date: Sun, 26 Aug 2018 18:06:05 +0000
Message-ID: <45616.c416057358@nixpkgs.nixlore.dev>
In-Reply-To: <45616@nixpkgs.nixlore.dev>
References: <45616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45616#issuecomment-416057358
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone with a darwin machine should investigate:

```
CMake Error at Source/cmake/OptionsQt.cmake:739 (find_package):
  Could not find a package configuration file provided by "Qt5Multimedia"
  (requested version 5.2.0) with any of the following names:
    Qt5MultimediaConfig.cmake
    qt5multimedia-config.cmake
  Add the installation prefix of "Qt5Multimedia" to CMAKE_PREFIX_PATH or set
  "Qt5Multimedia_DIR" to a directory containing one of the above files.  If
  "Qt5Multimedia" provides a separate development package or SDK, be sure it
  has been installed.
```
