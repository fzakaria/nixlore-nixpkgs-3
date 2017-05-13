From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Sat, 13 May 2017 10:42:26 +0000
Message-ID: <25619.c301240249@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-301240249
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh boy, i don't understand a word of the last two comments. However, let me explain it again. In order to compile the package pyside you need qtdesigner, which i suspect that we would do not provide for qt 4.8.7 for darwin right now. What's next?
Please try to build qt-4.8.7 with nix-build on darwin and check if we you get qtdesigner. 

Imho the only qt version in nixpkgs providing the qttools/qtdesigner stuff is qt5/5.8.
