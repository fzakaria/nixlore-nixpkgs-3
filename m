From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sun, 17 May 2026 09:06:28 +0000
Message-ID: <513364.c4470049261@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#issuecomment-4470049261
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260517090628.njsOt61_O0uIsBuysTzCtR0E-tGjPqJRU0Z0UvGna4E@z>

Fixed a race condition in the unit test; in particular using `xdotool ... --sync` now instead of IceWM key-bindings to maximize windows. Refined the screenshot taking to be in total sequence.
