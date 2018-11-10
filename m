From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start docker service on nix vagrant VM
Date: Sat, 10 Nov 2018 03:08:04 +0000
Message-ID: <49904.c437553682@nixpkgs.nixlore.dev>
In-Reply-To: <49904@nixpkgs.nixlore.dev>
References: <49904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49904#issuecomment-437553682
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so... with enabled `dockerd` and your user being part of the `docker` group the most obvious causes can be excluded :+1: 

So, the `nixbox` is the one from here, right? https://github.com/nix-community/nixbox

I'll see if I have sufficient time on one of the next weekends to have a closer look at this, then we'll see how we proceed ok? :)
