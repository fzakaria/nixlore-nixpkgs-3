From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Fri, 23 Jan 2015 10:26:54 +0000
Message-ID: <2281.c71174405@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71174405
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `proot` could be used (Linux only of course) to intercept the
syscalls and provide deterministic `uname`, system time etc. PID would be
tough to do deterministically.

On Fri Jan 23 2015 at 11:17:01 AM Vladimír Čunát notifications@github.com
wrote:

> Maybe it would be worth it to patch the uname utility available through
> stdenv in general (and similar other impurity sources).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71173366.
