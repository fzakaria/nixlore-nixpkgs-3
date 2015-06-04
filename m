From: "jtanguy" <jtanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 build is broken
Date: Thu, 04 Jun 2015 23:43:37 +0000
Message-ID: <7957.c109094590@nixpkgs.nixlore.dev>
In-Reply-To: <7957@nixpkgs.nixlore.dev>
References: <7957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7957#issuecomment-109094590
X-GitHub-Login: jtanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I didn't have all those errors. Even weirder, now it builds and the tests passes on my machine, on latest unstable (I just cleared the channel cache and `nixos-rebuild` my system).

However, now that I take a look back to my `/etc/nixos/configuration.nix` I have `which` in my `environment.systemPackages`, followed by a comment "Required by i3", but I don't remember why I put that there.
Maybe that could be a part of the problem?
