From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.35 -> 0.36
Date: Fri, 08 Nov 2019 13:23:58 +0000
Message-ID: <73000.c551786649@nixpkgs.nixlore.dev>
In-Reply-To: <73000@nixpkgs.nixlore.dev>
References: <73000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73000#issuecomment-551786649
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Will also backport to 19.09.

What version of mpd does 19.09 ship? I’ve had issues running
v0.36 against the mpd in 19.03 due to an API mismatch. IIRC the
“tagtypes” query doesn’t support arguments in older mpd versions,
but ncmpc is using that query as of v0.36. I can confirm that the mpd
from nixpkgs master works fine though.  

I’m not on nixos right now (work) so I can’t check myself.
