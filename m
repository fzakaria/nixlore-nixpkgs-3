From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-session: fix lock screen not working with light-locker
Date: Tue, 08 Aug 2017 07:44:34 +0000
Message-ID: <28004.c320878079@nixpkgs.nixlore.dev>
In-Reply-To: <28004@nixpkgs.nixlore.dev>
References: <28004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28004#issuecomment-320878079
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the screenLock option to provide some default screen locker (#23492), but I've not implemented the lockers that run as a daemon because I thought only gnome-screensaver used that approach (and I could find nothing about it). I'm still not familiar with NixOS expressions that are related to the Display Manager and graphical session so I don't know how to change this at the moment
