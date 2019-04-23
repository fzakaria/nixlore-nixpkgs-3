From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Tue, 23 Apr 2019 14:46:57 +0000
Message-ID: <60082.c485835026@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485835026
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:sparkles: I can reproduce steps 3-5 with a multi-monitor setup.

I tested that with a laptop with `Intel UHD Graphics 620`. Strangely enough though, if you use the pantheon greeter you cannot unlock a session with multi-monitors. Which in a way prevents the session from being killed altogether.
