From: "ECuris" <ECuris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Mon, 10 Dec 2018 21:30:10 +0000
Message-ID: <11556.c445980738@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-445980738
X-GitHub-Login: ECuris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I know this is an old one... But I experience the same thing using WindowMaker as the desktop environment & window manager, with  

echo $XDG_CURRENT_DESKTOP 
WindowMaker

It is dolphin 17.12.2 as shipped with Mageia 6. KDE/plasma is installed, selectable as a desktop, but not the one I want to use...

The work around 
XDG_CURRENT_DESKTOP=kde dolphin
works, but doesn't it signal a problem in dolphin finding of icons? Strangely, the icons do seem to appear in the icon selection contextual menu to edit icons associated with a file!
And there does not seem to be any configuration.nix file on my filesystem, so I don't know what this file is intended to to and where to create it...
