From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Mon, 20 Apr 2015 01:09:41 +0000
Message-ID: <7406.c94331336@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-94331336
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to break the grub.cfg into multiple files so that
other distros could at least pull in a list of menu entries. I'm sure
os-probing support would also make life easier.
On Apr 19, 2015 4:19 PM, "Patrick Callahan" notifications@github.com
wrote:

> Sorry if this comment is spammy, but I want to register my gratitude that
> you're working on this issue. I just installed NixOS on my laptop yesterday
> and so far I feel at once impressed and clumsy (kind of like learning
> Haskell, lol). One slightly irritating thing for me is that Ubuntu's
> os-probe function for some reason fails to detect NixOS, even though I have
> the partition mounted on Ubuntu under /media/NixOS. Since NixOS doesn't
> have a comparable feature yet, I've had to manually copy parts of my NixOS
> grub.cfg into my Ubuntu one, but that will get overwritten every time my
> Ubuntu instance gets a new kernel, and it's not automatically updated to
> respect NixOS' rollback features.
> 
> I'll probably eventually just write a script that dumps the $drive1,
> $drive2 assignments and menu entries from NixOS' grub.cfg and leaves out
> everything else, but an os-probe feature would be very, very welcome. I'm
> glad you're already working on it and feel lucky that you started looking
> at this just days before I started playing with the project. Thanks, folks!
> :-)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-94322407.
