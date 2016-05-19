From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce4 logout not working
Date: Thu, 19 May 2016 20:09:08 +0000
Message-ID: <15474.c220437746@nixpkgs.nixlore.dev>
In-Reply-To: <15474@nixpkgs.nixlore.dev>
References: <15474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15474#issuecomment-220437746
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, saving session never ends! (even though, I had unchecked `save session` when I tried to logout(above) so you'd think that the fact that saving session is broken shouldn't affect whether logout would work or not)

![sessionvirtualbox_nixos2_19_05_2016_23_03_52](https://cloud.githubusercontent.com/assets/19384416/15407932/506f1dca-1e16-11e6-8307-f3abe476dcb4.png)

This is in `~/.xsessions-errors`:
(xfce4-session:894): xfce4-session-WARNING **: xfsm_manager_load_session: Something wrong with /home/z/.cache/sessions/xfce4-session-vbox1:0, Does it exist? Permissions issue?

Only this folder exists:
`drwx------ 1 z users 22 May 19 00:06 thumbs-vbox1:0`
