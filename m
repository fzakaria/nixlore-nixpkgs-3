From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: disable tests
Date: Tue, 27 Aug 2019 18:35:23 +0000
Message-ID: <65612.c525429151@nixpkgs.nixlore.dev>
In-Reply-To: <65612@nixpkgs.nixlore.dev>
References: <65612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65612#issuecomment-525429151
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently if you run the tests in a tty with like no dbus running at all you will see a failure.
Someone brought this to my attention in irc a while ago when they triggered a mass rebuild and this failed at the checkPhase.
