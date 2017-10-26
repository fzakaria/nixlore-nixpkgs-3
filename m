From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robo3t: change .desktop name
Date: Thu, 26 Oct 2017 07:47:49 +0000
Message-ID: <30776.c339581183@nixpkgs.nixlore.dev>
In-Reply-To: <30776@nixpkgs.nixlore.dev>
References: <30776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30776#issuecomment-339581183
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea!

You can test it yourself if you have gnome.
You'll notice that when you open Robo3T and right click on it's dock icon there's no 'Add to Favorites'.

Now try to copy /run/current-system/sw/share/applications/Robo3T.desktop to ~/.local/share/applications/robo3t.desktop and restart gnome-shell.

Now there are 2 icons in gnome. Open the right one. I have tried both because I couldn't distinguish.
You'll notice that when you right click the dock icon you can now see 'Add to Favorites'.

To be sure this happens for real, rename ~/.local/share/applications/robo3t.desktop to ~/.local/share/applications/Robo3T.desktop and restart gnome-shell.

Now open again the right Robo3T application, or try both.
You'll notice that when you right click on dock there's no 'Add to Favorites' again.
