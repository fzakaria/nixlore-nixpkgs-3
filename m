From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change default timezone to UTC.
Date: Wed, 17 Dec 2014 05:48:44 +0000
Message-ID: <5332.c67280139@nixpkgs.nixlore.dev>
In-Reply-To: <5332@nixpkgs.nixlore.dev>
References: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332#issuecomment-67280139
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I'm maintaining a global fleet of servers, I'd rather have all
timestamps be in UTC without DST changes, so that logs are correlated
easily.

I think it makes more sense to have the timezone of your system be a
conscious decision vs an accidentally correct default.

Wout.

On Wed, Dec 17, 2014, 6:40 AM Michael Raskin notifications@github.com
wrote:

> @Mathnerd314 https://github.com/Mathnerd314 I think we are talking
> about the default, not about the reference point for explicit specification.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5332#issuecomment-67279668.
