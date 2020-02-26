From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Wed, 26 Feb 2020 23:46:56 +0000
Message-ID: <80037.c591702519@nixpkgs.nixlore.dev>
In-Reply-To: <80037@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#issuecomment-591702519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anyone who feels nix has mature enough infrastructure to ship this application in a robust way?

I do not this Nix modules are suitable for this. Without https://github.com/NixOS/nixpkgs/issues/22067, the module is pretty much useless for anything but the most trivial use case. That is also a reason I am not maintaining selfoss module even though I am upstream developer.
