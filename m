From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document staging purpose
Date: Sun, 02 Apr 2017 12:52:18 +0000
Message-ID: <10915.c290984523@nixpkgs.nixlore.dev>
In-Reply-To: <10915@nixpkgs.nixlore.dev>
References: <10915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10915#issuecomment-290984523
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be wrong here but I think you understood that the link to the section in the nixpkgs manual is broken: https://nixos.org/nixpkgs/manual/#idm140737319144352

But I actually meant the link we referred to inside the manual: http://comments.gmane.org/gmane.linux.distributions.nixos/13447

This is the relevant excerpt:
> It's only for non-breaking mass-rebuild commits. That means it's not to be used for testing, and changes must have been well tested already. [Read policy here](http://comments.gmane.org/gmane.linux.distributions.nixos/13447).

AFAIK it should point to a thread with a discussion about this topic (mass-rebuilds, staging, testing, ... ?) and our policy.
