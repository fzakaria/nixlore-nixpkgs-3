From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pelican: 3.7.1 -> 4.0.0
Date: Thu, 06 Dec 2018 16:03:41 +0000
Message-ID: <50669.c444924358@nixpkgs.nixlore.dev>
In-Reply-To: <50669@nixpkgs.nixlore.dev>
References: <50669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50669#issuecomment-444924358
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

pandoc is indeed still broken on 4.0.0, so updating the note is correct.

The sha256 hashsum mismatch on Darwin might have a reason similar to what's described at https://github.com/NixOS/nixpkgs/pull/48128#issuecomment-429195465 , though I don't see any obvious candidate.
