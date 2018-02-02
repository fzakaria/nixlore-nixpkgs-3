From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env silently collides propagated-user-env-packages
Date: Fri, 02 Feb 2018 08:38:52 +0000
Message-ID: <30775.c362521243@nixpkgs.nixlore.dev>
In-Reply-To: <30775@nixpkgs.nixlore.dev>
References: <30775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30775#issuecomment-362521243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably the fix would be fixing/isolating qt version more granularly if I recall what clever said correctly. In my case the collision was between 5.9.1 and 5.9.2, both residing in the same qt-5.9 directory. No doubt he will have better info.
