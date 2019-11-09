From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.35 -> 0.36
Date: Sat, 09 Nov 2019 13:44:44 +0000
Message-ID: <73000.c552101707@nixpkgs.nixlore.dev>
In-Reply-To: <73000@nixpkgs.nixlore.dev>
References: <73000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73000#issuecomment-552101707
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in that case I'll better revert the ncmpc bump for now on 19.09. We definitely don't want to bump mpd on the stable branches to 0.21 or apply that patch as it adds a new feature.

How about just adding the patch then? It’s a one line fix.

> We should bump mpd on master soon.

Agreed, #73112 !
