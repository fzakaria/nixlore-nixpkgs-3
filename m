From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Fri, 23 Jan 2015 12:10:40 +0000
Message-ID: <2281.c71185151@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71185151
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, but that could be exposed as a dependency. If you need the kernel
version, it becomes an input, otherwise you get e.g. 3.1415 or something
greppable.

On Fri Jan 23 2015 at 12:15:23 PM Vladimír Čunát notifications@github.com
wrote:

> uname shows e.g. the kernel version of the build machine.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71179672.
