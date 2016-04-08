From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessible documentation
Date: Fri, 08 Apr 2016 13:25:10 +0000
Message-ID: <11499.c207431526@nixpkgs.nixlore.dev>
In-Reply-To: <11499@nixpkgs.nixlore.dev>
References: <11499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11499#issuecomment-207431526
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been thinking about this with respect to my user profile (I don't tend to install lots of packages into the system profile); at the moment to get an info dir for these packages and to have a working apropos I have some horrible scripts which generate the relevant indexes for my profile into some custom directories.

What I am wondering is (and maybe someone here will have a view?) whether there is any way to persuade nix-env to do this, by (say) adding a post-build hook for the user's environment which does this job.

It seems like quite a common thing to want to be able to do: generate a user (or system) profile, and then build an index of all the things that went into it.
