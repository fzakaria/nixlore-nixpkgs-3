From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses apps get displayed incorrectly
Date: Fri, 15 Sep 2017 07:30:29 +0000
Message-ID: <29355.c329704872@nixpkgs.nixlore.dev>
In-Reply-To: <29355@nixpkgs.nixlore.dev>
References: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355#issuecomment-329704872
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what causes this, but from what we know it could be

* ncurses 
* terminal
    * xfce4-terminal (@matthiasbeyer)
    * konsole (@vcunat)
    * alacritty (@mguenter)

or something else which is related to

* bmon
* mutt
* ncmpcpp
* htop
* ranger
* tig (just saw some misbehavings there despite my initial msg)
