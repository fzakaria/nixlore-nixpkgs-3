From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Sat, 19 Mar 2016 14:11:44 +0000
Message-ID: <14019.c198709942@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-198709942
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes 
gnome3.gedit, chromium, and firefox didn't work.
I can reproduce the problem if I make a new NixOS install.
I tested on none+xmonad, kde4  and kde4+xmonad, all of them break fcitx in gtk applications.
