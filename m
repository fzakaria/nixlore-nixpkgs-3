From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fped: init at unstable-2017-05-11
Date: Fri, 12 Apr 2019 22:22:23 +0000
Message-ID: <51285.c482740965@nixpkgs.nixlore.dev>
In-Reply-To: <51285@nixpkgs.nixlore.dev>
References: <51285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51285#issuecomment-482740965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yay, that's what we just removed.
> […](#)
> On Fri, 12 Apr 2019, 20:48 worldofpeace, ***@***.***> wrote: Build failed with ppmcolormask: can't open color names dictionary file from the path '/usr/local/netpbm/rgb.txt:/usr/share/netpbm/rgb.txt:/etc/X11/rgb.txt:/usr/lib/X11/rgb.txt:/usr/share/X11/rgb.txt:/usr/X11R6/lib/X11/rgb.txt' and Environment variable RGBDEF not set. Set RGBDEF to the pathname of your rgb.txt file or don't use color names. make: *** [Makefile:116: icons/point.xpm] Error 1 So I guess another environment variable to set? — You are receiving this because you commented. Reply to this email directly, view it on GitHub <[#51285 (comment)](https://github.com/NixOS/nixpkgs/pull/51285#issuecomment-482683277)>, or mute the thread <https://github.com/notifications/unsubscribe-auth/AArCY9pme2k4erB7nnE4S-kry_x6W5cgks5vgNTmgaJpZM4Y746g> .

Yep it was https://github.com/NixOS/nixpkgs/pull/51285#discussion_r238277498

##### Yay?
