From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious failed mount units block other services from starting
Date: Mon, 28 Apr 2014 14:36:11 +0000
Message-ID: <2362.c41565516@nixpkgs.nixlore.dev>
In-Reply-To: <2362@nixpkgs.nixlore.dev>
References: <2362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2362#issuecomment-41565516
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should I have a failed unit for a mount I never requested and don't need? That's why I considered it spurious. I don't remember right now where it depended on this and why, I can take a look later today (but IMO the failed units are by themselves a bug even if nothing functional is broken)
