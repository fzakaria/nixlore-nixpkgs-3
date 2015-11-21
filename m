From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 19:52:23 +0000
Message-ID: <11001.c158677422@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158677422
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, makes sense. The old `pre-build-hook` still exists and should be able to read __impureHostDeps, so should I just revert to that?
