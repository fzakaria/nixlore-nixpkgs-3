From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeamSpeak 3, missing libquazip.so
Date: Tue, 13 Oct 2015 11:15:56 +0000
Message-ID: <10356.c147685647@nixpkgs.nixlore.dev>
In-Reply-To: <10356@nixpkgs.nixlore.dev>
References: <10356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10356#issuecomment-147685647
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teamspeak 3.0.17 broke the use of nix provided quazip and qt libs (teamspeak wants to provide it's own but generally I prefer that we avoid using provided binaries when we can avoid it), hadn't gotten around to fixing it.

Fixed in #10372
