From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing qt{4,5}SDK
Date: Fri, 21 Aug 2015 07:33:39 +0000
Message-ID: <9342.c133315709@nixpkgs.nixlore.dev>
In-Reply-To: <9342@nixpkgs.nixlore.dev>
References: <9342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9342#issuecomment-133315709
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel, adding Qt lib to propagated build inputs instead of just build inputs doesn't make Qt Creator remember the location of qmake.
