From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Fri, 19 Aug 2016 13:54:14 +0000
Message-ID: <17822.c241024467@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-241024467
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Aug 19, 2016, at 03:41 PM, Nikolay Amiantov wrote:

> I want to also rewrite hidepid module to set needed options here -- it
> would be much cleaner and preserve our mount options (which hidepid would
> now lose on remount). However, it would require making
> `boot.specialFileSystems` a set after all to be able to add an option,
> and thus #11484 (toposort).
> 
> cc @joachifm 

As far as I can ascertain, hidepid is not lost on remount. +1 on getting
rid of the systemd unit, though, as long as functionality is retained.
