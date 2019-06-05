From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Wed, 05 Jun 2019 16:52:13 +0000
Message-ID: <61348.c499166338@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-499166338
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Little update:
I managed to build clang as qtcreator runtime dependency for clazy and clang-tidy analysis, but i need some time to test it.
Unfortunately clang-lazy -> clazy patch still needed. They [fixed](https://code.qt.io/cgit/qt-creator/qt-creator.git/commit/src/plugins/clangtools/clangtidyclazyrunner.cpp?id=53c407bc0c87e0b65b537bf26836ddd8e00ead82) it in qtcreator development tree, but it didn't make it into 4.9.1 release. So i would just add comment about it.
