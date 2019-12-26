From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoModule: support impure modules
Date: Thu, 26 Dec 2019 12:25:51 +0000
Message-ID: <76532.c569050038@nixpkgs.nixlore.dev>
In-Reply-To: <76532@nixpkgs.nixlore.dev>
References: <76532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76532#issuecomment-569050038
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I like this being in nixpkgs in at, but I see there might be usecases.

If this gets merged, we should at least print a big warning with `lib.warn`, so people don't accidentially use this when filing PRs.
