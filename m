From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] [WIP] X11 updates and refactor
Date: Thu, 27 Dec 2018 03:05:18 +0000
Message-ID: <48549.c450062866@nixpkgs.nixlore.dev>
In-Reply-To: <48549@nixpkgs.nixlore.dev>
References: <48549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48549#issuecomment-450062866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at this point it would be cleaner, to restart from current staging - wdyt? any suggestions, what i should take into account when redoing all this?

They just meant to change the base branch to staging. These changes should be delivered there for sure since it's going to rebuild **lots** of things and it would halt dev on master.
