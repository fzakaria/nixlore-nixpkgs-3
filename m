From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Thu, 19 Mar 2020 22:58:23 +0000
Message-ID: <69130.c601454749@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-601454749
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Leaving only technical comments, I haven't heard of the project yet and can't comment on it.
> 
> I have a slight worry that this is abandoned on init (2016-03-24, copyright on the website till 2010). It seems a bit like this is a "because I can" project that was mostly done for the novelty. Are you actually using this day-to-day @millerjason?

The original versions date back to 2002, so while the full history isn't in github there have been a number of releases over a decade span (see vim.org for history).  By measures of vim karma, github stars, or forks this is above other things recently accepted into Nix.  You will find users have filed issues against vim as recently as 2019 (https://github.com/vim/vim/issues/4974) referencing it so I do not consider it abandoned.  Emacs key bindings haven't changed in a long time, so I don't expect this module to need constant modifications.

I do use this day-to-day and find it the best way to support emacs key binding in vim.  Its complexity to setup outside of Nix does make it hard for novice users to adopt, but Nix helps a lot in that respect.
