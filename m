From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Licence fixes
Date: Fri, 16 Nov 2018 19:09:14 +0000
Message-ID: <50464.c439495476@nixpkgs.nixlore.dev>
In-Reply-To: <50464@nixpkgs.nixlore.dev>
References: <50464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50464#issuecomment-439495476
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>OTOH: why remove NPOSL ?

Because nothing uses it.

edit: to clarify, I understand `lib/licenses.nix` more as a reference to allow avoiding duplication of licence attrs across the whole of nixpkgs, not a database of licences (especially nonfree ones) and as such leaving unnecessary stuff out makes sense.
