From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pantheon: enable lightdm gtk greeter
Date: Fri, 02 Oct 2020 16:52:27 +0000
Message-ID: <58858.c702842619@nixpkgs.nixlore.dev>
In-Reply-To: <58858@nixpkgs.nixlore.dev>
References: <58858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58858#issuecomment-702842619
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello all,
> 
> there is just one weird thing about Pantheon here:
> 
> I am using LightDM with lightdm-gtk-greeter. (see https://bbs.archlinux.org/viewtopic.php … 4#p1928724 )
> 
> When I log out of the current session, I expect that I get back to the login screen (greeter) asking me to choose my DE and to log in again.
> 
> Instead, when using Pantheon, the screen blanks and afterwards, the Pantheon wallpaper reappears but without WingPanel and/or Plank. There is also no right-click menu anymore when clicking on the desktop.
> 
> All I can do in this situation is switching to a text console and either kill X or reboot.
> 
> As this does not happen with xfce, I assume that there is some Pantheon setting that needs to be corrected.
> 
> Thank you very much for any hint in advance and kind regards,
> DAC324

Hi, I would recommend that you use pantheon's lightdm greeter as it is tested to work with pantheon and will integrate with the desktop properly. Could you open a new issue with these details? I'm also wondering which release you're on, this PR is for an EOL one which I can't provide support for. This issue does at least ring a bell for me with 20.09 and unstable
