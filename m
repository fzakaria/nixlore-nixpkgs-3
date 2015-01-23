From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add (optional) license white/blacklisting
Date: Fri, 23 Jan 2015 14:51:27 +0000
Message-ID: <5892.c71203699@nixpkgs.nixlore.dev>
In-Reply-To: <5892@nixpkgs.nixlore.dev>
References: <5892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71203699
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, when you're happy please squash the commits and let me know.

On Fri Jan 23 2015 at 3:44:49 PM Matthias Beyer notifications@github.com
wrote:

> Somehow, setting the environment variable did not work.
> 
> Doing
> 
> nixos-rebuild dry-run -v -I nixpkgs=~/nixpkgs
> 
> Fails because the linux kernel has a blacklisted license... yay!
> 
> I will do more debugging now...
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71202636.
