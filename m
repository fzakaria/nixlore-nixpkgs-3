From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BD+ decoding library does not work
Date: Sat, 14 Dec 2019 13:01:41 +0000
Message-ID: <75646.c565715002@nixpkgs.nixlore.dev>
In-Reply-To: <75646@nixpkgs.nixlore.dev>
References: <75646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-565715002
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other disc played fine, showing only the following errors in the console:
```
$ vlc
VLC media player 3.0.8 Vetinari (revision 3.0.8-0-gf350b6b5a7)
[00000000015bc5d0] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[00000000015bf5b0] main playlist: playlist is empty
bdj.c:746: BD-J check: Failed to load JVM library
bdj.c:746: BD-J check: Failed to load JVM library
```

And opening a pop-up window saying that VLC cannot show the menu because of missing Java. But the movie played fine anyway.
