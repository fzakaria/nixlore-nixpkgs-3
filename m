From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: Setuid interface
Date: Wed, 08 Feb 2017 12:28:10 +0000
Message-ID: <22532.c278315924@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532#issuecomment-278315924
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, makes sense.

Playing devil's advocate on my own proposal but what do you think of having the package select the uid/gid of the setuid like I implemented? I'm a bit concerned that the uid/gid list is a system concern instead.
