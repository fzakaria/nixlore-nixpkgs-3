From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 Activities window crashes
Date: Fri, 06 Feb 2015 09:12:00 +0000
Message-ID: <6191.c73207647@nixpkgs.nixlore.dev>
In-Reply-To: <6191@nixpkgs.nixlore.dev>
References: <6191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6191#issuecomment-73207647
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 06/02/2015 05:02, Edward Amsden wrote:

> The Gnome3 activities window crashes randomly (i.e. not every time)
> but frequently. Occasionally this results in a broken session with
> undecorated windows and no Gnome shell. This is a fresh NixOS install
> on a new Thinkpad Y50-70 UHD.
> 
> X.0.log: https://gist.github.com/eamsden/1740508003759572f80f
> journalctl -b | grep gnome:
> https://gist.github.com/eamsden/016852973799db9758d3
> 
> In particular the journalctl line
> 
> |gnome-session-wrapped[2548]: WARNING: Application 'gnome-shell.desktop' killed by signal 5
> |
> 
> seems relevant.
> 
> It's weird, I'm using gnome 3 since months and never had this problem.
> How much ram do you have? Also it seems it could be triggered by
> gnome-terminal misbehaving with X, could you try not using
> gnome-terminal for a while and see if it crashes again?
