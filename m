From: "OJFord" <OJFord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Thu, 02 Feb 2017 19:21:00 +0000
Message-ID: <21801.c277055183@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-277055183
X-GitHub-Login: OJFord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to use alacritty, but what's the status of this? #21800 has been merged, but I don't think this works regardless?

If I build manually, having added the dependencies to my configuration.nix, I have the issue described in jwilm/alacritty#275 - but the solution there of adding a directory to `$LD_LIBRARY_PATH` is no good, since the directory doesn't exist on my system...
