From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Sat, 20 Feb 2016 08:37:55 +0000
Message-ID: <12957.c186542888@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-186542888
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree. It is doing exactly what was intended.

So blocking avahi functionality (with `services.avahi` enabled) is the intended behavior? I think not.

What do you want to do about that? Implicitly disable `networking.firewall` when enabling `services.avahi`? That would be the only sensible thing to do in that case. Yet …
