From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 16 Sep 2019 14:20:36 +0000
Message-ID: <68608.c531799295@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-531799295
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Failed build log](https://gist.github.com/hedning/e3611ffbd9bf4a928c5c6d52afde9eca) of webkitgtk 2.26.0: https://github.com/NixOS/nixpkgs/commit/8b72d1979b1a81040eb48f9b646a6d00826ba414:

> lib/libWTFGTK.a(lib/../Source/WTF/wtf/CMakeFiles/WTF.dir/MediaTime.cpp.o):MediaTime.cpp:function WTF::MediaTime::setTimeScale(unsigned int, WTF::MediaTime::RoundingFlags): error: undefined reference to '__divmodti4'
collect2: error: ld returned 1 exit status

Not sure how to fix this (and the error occurs really late in the build annoyingly enough :(
