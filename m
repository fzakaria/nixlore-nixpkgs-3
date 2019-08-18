From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 23:01:04 +0000
Message-ID: <66762.c522365241@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522365241
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with musl might be another way to shave off some bits, but it's not really used anywhere yet.

Anyway, we both proved the size reductions we could archieve seem to be pretty large, which IMHO should justify its inclusion in nixpkgs, as a separate derivation.
