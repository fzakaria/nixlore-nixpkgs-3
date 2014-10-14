From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjre on Darwin points at missing libraries
Date: Tue, 14 Oct 2014 15:10:04 +0000
Message-ID: <4523.c59061460@nixpkgs.nixlore.dev>
In-Reply-To: <4523@nixpkgs.nixlore.dev>
References: <4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4523#issuecomment-59061460
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
10:03:21 Hermes:~/dl/pb9p94p75yb7sscz212nbal6m7qzka79-openjdk-1.7.0-u60-unofficial-macosx-x86_64-bundle/jdk1.7.0.jdk $ otool -L ./Contents/Home/jre/lib/libfontmanager.dylib
./Contents/Home/jre/lib/libfontmanager.dylib:
    @rpath/libfontmanager.dylib (compatibility version 1.0.0, current version 1.0.0)
    /usr/X11/lib/libfreetype.6.dylib (compatibility version 14.0.0, current version 14.2.0)
    @rpath/libawt.dylib (compatibility version 1.0.0, current version 1.0.0)
    /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 159.1.0)
    /usr/lib/libstdc++.6.dylib (compatibility version 7.0.0, current version 52.0.0)
    @rpath/libjava.dylib (compatibility version 1.0.0, current version 1.0.0)
    @rpath/libjvm.dylib (compatibility version 1.0.0, current version 1.0.0)
```
