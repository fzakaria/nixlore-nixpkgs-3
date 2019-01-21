From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE font letter missing problem on linux (not nixos)
Date: Mon, 21 Jan 2019 20:00:47 +0000
Message-ID: <22719.c456184988@nixpkgs.nixlore.dev>
In-Reply-To: <22719@nixpkgs.nixlore.dev>
References: <22719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22719#issuecomment-456184988
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that we ran into this issue using Nix packages under CentOS 7.  The interesting thing about it though is that it only seemed to affect one of our two CentOS 7 machines.

Ultimately this seems to have been due to the one machine defaulting to `off` and the other to `lcd`.  Probably due to them running different desktop environments (xfce vs mate, respectively).
