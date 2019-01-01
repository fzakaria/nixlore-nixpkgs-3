From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Tue, 01 Jan 2019 21:22:45 +0000
Message-ID: <52989.c450757834@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#issuecomment-450757834
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is good :+1: 

Last comment for improvement would be that the `data` package and the `engine` aren't exposed in `all-packages.nix`. I think we should do this.

And if you do that be sure to add meta attributes to the `data` derivation. Also specify that it's just data files in the description.
