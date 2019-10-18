From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Fri, 18 Oct 2019 22:09:21 +0000
Message-ID: <71362.c543974482@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-543974482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try reverting 361b5f7f6533c2b597057805b16bdf229d675d15, and see what changes?
That's the only pulseaudio related change that happened on master.

Are you using unstable? (nixos-info output would be helpful)
