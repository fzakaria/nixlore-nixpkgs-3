From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Mon, 06 Aug 2018 17:34:47 +0000
Message-ID: <23590.c410788488@nixpkgs.nixlore.dev>
In-Reply-To: <23590@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#issuecomment-410788488
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the above reviewers that this should probably be made into "`nixpkgs` support states" instead, i.e. not NixOS-specific. I'd add a `trace` somewhere around the top-level `./default.nix`.
