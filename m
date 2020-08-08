From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Sat, 08 Aug 2020 17:55:08 +0000
Message-ID: <77632.c670956130@nixpkgs.nixlore.dev>
In-Reply-To: <77632@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#issuecomment-670956130
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Due to regressions in CMake 3.18, `CMAKE_OSX_ARCHITECTURES=x86_64` now causes problems for Linux builds. I've opened #94952 to see if it makes sense to set this only on Darwin, but I'm not familiar with the details and reasons here (maybe we want a unified set of flags for all platforms?). Feel free to voice your opinion in #94952 if you have time for a quick look. Thanks :)
