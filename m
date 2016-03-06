From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd-sysusers
Date: Sun, 06 Mar 2016 08:03:55 +0000
Message-ID: <3191.c192826725@nixpkgs.nixlore.dev>
In-Reply-To: <3191@nixpkgs.nixlore.dev>
References: <3191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3191#issuecomment-192826725
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While using an “official” way to do declarative users would be nice, I believe our current scripts are quite mature by now.

Are there any good arguments for switching? My impressions are:
- It seems to be a quite small feature in systemd, how bug-free is it really?
- The manpage for `sysusers.d` doesn’t exist on my system
- Yet another thing that depends on systemd

@Mathnerd314, do you want to implement that? Otherwise it vote for close.
