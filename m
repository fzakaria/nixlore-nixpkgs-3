From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Wed, 01 Nov 2017 21:53:53 +0000
Message-ID: <30977.c341254673@nixpkgs.nixlore.dev>
In-Reply-To: <30977@nixpkgs.nixlore.dev>
References: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-341254673
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something that should be fixed (and already tracked in an issue)? Or something that most likely can't be fixed?

That is tricky. I don't know how to fix it without breaking Qt plugins. For example, many KDE programs provide Qt plugins for interoperability; this is how you get a Konsole (terminal) window inside a Dolphin (file manager) window if Konsole is installed (and otherwise not). This type of integration seems like a core feature of desktop applications and I really don't want to do that.

Having said that, most likely it CAN be fixed, but so far I don't know how.
