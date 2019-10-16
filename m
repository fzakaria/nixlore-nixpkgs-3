From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasma-5: 5.16.5 -> 5.17.0
Date: Wed, 16 Oct 2019 19:04:56 +0000
Message-ID: <71232.c542846857@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232#issuecomment-542846857
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently blocked by the plasma startup script which has been completely rewritten in C++ (was previously made in Bash)

Which component? Can you link the current expression and the patch?
We can then examine the C++ code and see what needs to be implemented/re-implemented in the patch for it.

Edit: guessing source is
* https://phabricator.kde.org/source/plasma-workspace/browse/master/startkde/startplasma.cpp

old patch is 
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch

Cc @ttuegel  ^
