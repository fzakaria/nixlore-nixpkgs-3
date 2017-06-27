From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Tue, 27 Jun 2017 03:11:41 +0000
Message-ID: <12516.c311240686@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-311240686
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick note regarding the conclusion here -- it looks like NixOS does currently have SLiM set as the default display manager. If you configure NixOS without a desktop environment and with no `services.xserver.displayManager` set then it will default to SLiM.

I'm not sure if that's what we want though given the concerns with SLiM mentioned in this thread.
