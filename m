From: "SmilingHorse" <SmilingHorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc doesn't work
Date: Thu, 14 Mar 2019 16:28:24 +0000
Message-ID: <57214.c472949132@nixpkgs.nixlore.dev>
In-Reply-To: <57214@nixpkgs.nixlore.dev>
References: <57214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57214#issuecomment-472949132
X-GitHub-Login: SmilingHorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same:
```
$ vlc
VLC media player 3.0.4 Vetinari (revision 3.0.4-0-gf615db6332)
[0000000001d225d0] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
Cannot mix incompatible Qt library (version 0x50b01) with this library (version 0x50b03)
Aborted
```

cvlc works fine for both audio and video files though without the on-screen interface so you're limited to the keybindings for navigation: https://wiki.videolan.org/QtHotkeys/
