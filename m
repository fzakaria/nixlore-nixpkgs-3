From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sat, 17 Aug 2019 18:52:23 +0000
Message-ID: <66762.c522261919@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522261919
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like having a minimal python for these and other noninteractive, script-style tasks.

Having it explicitly named `python3Minimal` avoids people accidentially using the "wrong python version", as it was the case before #19309.

We probably want to document the existence of it once some scripts start using it, but I'd be fine with merging this as it is.
