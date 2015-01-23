From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add (optional) license white/blacklisting
Date: Fri, 23 Jan 2015 14:41:03 +0000
Message-ID: <5892.c71202098@nixpkgs.nixlore.dev>
In-Reply-To: <5892@nixpkgs.nixlore.dev>
References: <5892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71202098
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. The -v shows that it is using your copy of the tree? Start
debugging ;-)

On Fri Jan 23 2015 at 3:38:13 PM Matthias Beyer notifications@github.com
wrote:

> With GPLv2 blacklisted and a new environment.systemPackages entry for cups,
> which is GPLv2, the nixos-rebuild dry-run -v actually works, but it
> should fail, shouldn't it? :-)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71201697.
