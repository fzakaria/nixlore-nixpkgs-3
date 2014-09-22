From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remote unlocking encrypted root partition
Date: Mon, 22 Sep 2014 21:27:24 +0000
Message-ID: <4196.c56445934@nixpkgs.nixlore.dev>
In-Reply-To: <4196@nixpkgs.nixlore.dev>
References: <4196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4196#issuecomment-56445934
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not very in-depth, but:
http://nixos.org/nixops/manual/#opt-deployment.storeKeysOnMachine

You can use nixops to manage an existing system, simply give nixops the
system configuration, host name and ssh key. You can also tell it to do
builds on the remote system.
Basically instead of administering your system from the system, you
administer it from some other system.

On Mon, Sep 22, 2014 at 10:42 PM, Jascha Geerds notifications@github.com
wrote:

> @wmertens https://github.com/wmertens Is there more documentation on
> this topic? (apart from the short variable description). It looks like
> nixops doesn't use dropbear to get the job done.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4196#issuecomment-56439767.
