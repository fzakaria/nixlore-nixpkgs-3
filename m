From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Fri, 04 Mar 2016 00:40:38 +0000
Message-ID: <13552.c192037540@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-192037540
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(OT) @vcunat @zimbatm Was missing this, too. Even having `compose = f: g: x: f (g x)` in `lib/triivial` would be a great step forward.
I also thought about a `composeN` function that takes a list of functions and composes them all from right to left (since without operator it quickly degrades to `(compose (compose (compose …)))`
