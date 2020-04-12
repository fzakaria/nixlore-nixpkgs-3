From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission-remote-gtk missing icons
Date: Sun, 12 Apr 2020 08:14:39 +0000
Message-ID: <84983.c612580315@nixpkgs.nixlore.dev>
In-Reply-To: <84983@nixpkgs.nixlore.dev>
References: <84983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84983#issuecomment-612580315
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just that there is no "package" with the name "high contrast" that's an icon theme.

Yeah, my bad for saying I manually installed it. It came in from something else, but it's a common theme I've had on a lot of distros for sure.

![2020-04-12-025241_grim](https://user-images.githubusercontent.com/3146494/79064020-fc549280-7c6a-11ea-8abf-3bb615f53f70.png)



> Do you see any warnings when you run the program from console?

Tons! I've just gone through hell trying to show you. I copied the lines from my terminal, the paste was too big for paste.debian.net. I started pasting it into emacs thinking maybe I could run "uniq" on it or something to take out duplicate lines. I got a little red watch loading symbol. I try `wl-paste | less` to take a look at the paste quick and then my entire machine seems to hang, mouse won't move. I gave it 3-5 minutes (confirmed by the clock in my panel no longer updating) and then had to hold in the power button. Now I've rebooted, had to rewrite a portion of this post, take the errors again (saved to a text file this time), and worse yet Firefox crashed shortly after launch (maybe worthy of another report, seems to happen on first launch after every reboot).
I've also realized that the little timestamps in the errors mean `uniq` wouldn't help me here unless I removed them all.

I closed transmission-remote-gtk sooner after opening it since it probably spits errors out forever, so I was able to fit it on the debian paste site now it looks like.
https://paste.debian.net/plainh/f5f4c223

edit: some errors came on there own, but I also made sure to hover my cursor over the buttons missing their icons which generated more specific errors I believe
