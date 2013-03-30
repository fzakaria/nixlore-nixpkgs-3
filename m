From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xfce
Date: Sat, 30 Mar 2013 21:35:22 +0000
Message-ID: <328.c15682325@nixpkgs.nixlore.dev>
In-Reply-To: <328@nixpkgs.nixlore.dev>
References: <328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328#issuecomment-15682325
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, got it. Another thing one probably could add here: brightness-control
applet loses its position after reboot. Did you notice things like that on
your machines? I'm not sure if it is Xfce issue or not, because my laptop's
lid-battery-media keys are not well-supported. It could be a hardware
problem as well.

Sergey

2013/3/30 Vladimír Čunát notifications@github.com

> Thanks for report. I would also like to fix the first one, but I don't
> have a clue how automounting works.
> 
> I also encounter one new thing (perhaps Xfce issue): after waking from
> suspend-to-disk sometimes the system immediately goes to suspend-to-ram.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/328#issuecomment-15673458
> .
