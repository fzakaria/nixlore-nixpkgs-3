From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sat, 04 Apr 2020 14:43:00 +0000
Message-ID: <72074.c609038899@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-609038899
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Good question. I am not sure why the number of commits and diff is so large at the top, especially when @jtojnar was merging in bits of this that were ready. Maybe github is wrong again? My guess is that it would be best to 

1. Ensure thing are merged in when possible so this doesn't grow faster than it needs to.

2. Try to get things at least evaluating before worrying about getting them building.

But maybe there's another strategy here I am missing.
