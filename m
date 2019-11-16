From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.physlock.lockOn.extraTargets does not lock after startup
Date: Sat, 16 Nov 2019 21:45:55 +0000
Message-ID: <33168.c554677287@nixpkgs.nixlore.dev>
In-Reply-To: <33168@nixpkgs.nixlore.dev>
References: <33168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33168#issuecomment-554677287
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, physlock *does* lock, but it asks for the root password and it drops you in tty1 afterwards, instead of in your graphical session.
