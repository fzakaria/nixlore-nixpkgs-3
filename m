From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add whitespace support for submission parameters
Date: Wed, 23 Dec 2026 10:12:56 +0000
Message-ID: <605285.c7988568712@nixpkgs.nixlore.dev>
In-Reply-To: <605285@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285#issuecomment-7988568712
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223101256.ohksSOEIEhH1C7MjsQsfbzInUVJEqyo1kwic15N4pOE@z>

Is that a useful test to keep around?

IMO the whole security migration story could have been a `lib.warnIf`, when no encryption is configured. I wouldn't want to backport that though, so I'm leaving it out of this PR.
