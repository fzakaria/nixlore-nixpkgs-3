From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Sun, 27 Sep 2015 07:49:53 +0000
Message-ID: <9732.c143527775@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-143527775
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing total freeze on kernel 3.18.21, 4.1.7, and 4.2 on nixos-unstable: 16.03pre69463.68bd8e4 (Emu) with Virtualbox 5.0.4

I can't trigger the freeze in a deterministic manner, but it happen every time after having launch a Virtualbox VM (sometimes seconds after, sometimes minutes). I did not find any error in the log that seems to relate to the freeze though :/

How can I revert to the 3.8.16 kernel? I there a way to override the version of the kernel (+ sha)?
