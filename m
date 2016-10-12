From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker deamon not restarted after upgrade
Date: Wed, 12 Oct 2016 13:19:17 +0000
Message-ID: <19478.c253210926@nixpkgs.nixlore.dev>
In-Reply-To: <19478@nixpkgs.nixlore.dev>
References: <19478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19478#issuecomment-253210926
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have seen this when changing my docker configuration and running `nixos-rebuild switch` (adding a private repository).
I don't think we manage the socket and restarting docker does not kill the socket.
I am unsure whether this can be considered an upstream bug or not.
Maybe somebody with more in-depth Docker experience can look into this?
