From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grisbi: preferences are never saved
Date: Fri, 22 Nov 2019 10:54:32 +0000
Message-ID: <73880.c557487234@nixpkgs.nixlore.dev>
In-Reply-To: <73880@nixpkgs.nixlore.dev>
References: <73880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73880#issuecomment-557487234
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, grisbi comes with the dconf adapter, able to talk with the system daemon. But you need this daemon running. A bit like an X server in a sense. grisbi comes with the X client things, but expects an X server to be already running. If you try to run grisbi from a tty, it will fail with a message about the missing X server, much like it did fail here with the missing dconf daemon (with a cryptic message I admit).
> 
> We could create a nixos option like `programs.grisbi.enable` that would install grisbi and ensure that dconf is running, but that seems a bit overkill.

That makes sense, thank you all.
