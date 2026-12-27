From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tidalapi: 0.8.11 -> 0.9.0
Date: Sun, 27 Dec 2026 15:10:58 +0000
Message-ID: <603509.c8123461990@nixpkgs.nixlore.dev>
In-Reply-To: <603509@nixpkgs.nixlore.dev>
References: <603509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603509#issuecomment-8123461990
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227151058.RbdOo_oEK8Z3PDULDh1hCcK7Pof-78Yj8wPeTIEIvBk@z>

@RossSmyth

Yeah you are right, I just checked and mopidy-tidal will need an update from 0.3.12 to 0.3.14. As a committer, would you recommend we close this one and create a new one where we bump both so we do not ship a breaking package, or should we merge this first and bump mopidy-tidal just next? I'm fine with either and have a working build, I would like your opinion :)
