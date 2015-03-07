From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for X server to run in tty1 with various display managers
Date: Sat, 07 Mar 2015 11:45:33 +0000
Message-ID: <6678.c77685951@nixpkgs.nixlore.dev>
In-Reply-To: <6678@nixpkgs.nixlore.dev>
References: <6678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6678#issuecomment-77685951
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIR this is a change that `logind` guys are trying to enforce, see also https://unix.stackexchange.com/questions/141604/why-x-server-runs-on-tty1-and-not-tty7-on-arch-linux . It also appeals to me more aesthetically (since I use only one X server and it seems more logical for me to have it on tty1). I haven't changed the default behavior though -- I don't think we should force this on users.
