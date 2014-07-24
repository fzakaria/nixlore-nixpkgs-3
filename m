From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/munin: change activationScript to preStart script
Date: Thu, 24 Jul 2014 16:43:28 +0000
Message-ID: <3359.c50044562@nixpkgs.nixlore.dev>
In-Reply-To: <3359@nixpkgs.nixlore.dev>
References: <3359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3359#issuecomment-50044562
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, would you mind if I merge this, and then we can later figure out the dependencies between munin and other services?

I'm sure we could, e.g. if postgresql was enabled, add a dependency between munin and postgresql, that whould cause munin to be scheduled after postgresql. (systemd has many dependency variants, I don't remember them all.)
