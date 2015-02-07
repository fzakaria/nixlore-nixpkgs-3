From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is the nixos/gui folder still alive?
Date: Sat, 07 Feb 2015 15:47:47 +0000
Message-ID: <6207.c73369384@nixpkgs.nixlore.dev>
In-Reply-To: <6207@nixpkgs.nixlore.dev>
References: <6207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6207#issuecomment-73369384
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No this was an early attempt that I made while we were still using the svn repository.  It depends on an old version of xulrunner, and as we did not had any JSON output at the time, I made it such that it parse the xml output of nixos-option (which was made for it).

It used to worked, but I failed at communicating about it:
http://old.nabble.com/NixOS%3A-Graphical-User-Interface-td31467386.html
http://nbp.name/img/nixos-gui.png
