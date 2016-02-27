From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootstrap: enable https for bootstrap curl using wolfssl
Date: Sat, 27 Feb 2016 14:46:53 +0000
Message-ID: <11287.c189655316@nixpkgs.nixlore.dev>
In-Reply-To: <11287@nixpkgs.nixlore.dev>
References: <11287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11287#issuecomment-189655316
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather use Nix's builtin fetchurl function. That would allow us to get rid of curl in the bootstrap altogether. I'll see if I can get that to work in the next few days.
