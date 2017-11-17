From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login with dropbox-cli
Date: Fri, 17 Nov 2017 15:39:13 +0000
Message-ID: <31667.c345277644@nixpkgs.nixlore.dev>
In-Reply-To: <31667@nixpkgs.nixlore.dev>
References: <31667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31667#issuecomment-345277644
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly question, but I assume you have tried left- and right-clicking the icon?

Have you deleted `~/.dropbox-dist`? This is where Dropbox installs itself; clearing that directory can fix some problems related to stale installations.
