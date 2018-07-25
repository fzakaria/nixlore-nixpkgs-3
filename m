From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Wed, 25 Jul 2018 15:05:13 +0000
Message-ID: <43992.c407787227@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407787227
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>On the GPaste/sessionPath issue; We could keep gnome3.sessionPath by adding the code to displayManager.sessionCommands. Checking against eg. $XDG_CURRENT_DESKTOP would keep the current behavior of only applying the sessionPath when launching a gnome session too.

That seems ok for now yet, we should just probably fix it instead of using `sessionPath`.

I personally still need `sessionPath` as I've ran into issues like with nautilus and gpaste a few times already, and don't actually have the time to fix them canonically.
