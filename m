From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Wed, 10 Feb 2016 11:26:29 +0000
Message-ID: <12548.c182324010@nixpkgs.nixlore.dev>
In-Reply-To: <12548@nixpkgs.nixlore.dev>
References: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548#issuecomment-182324010
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The downside...

I see. Just checking `git co some-channel-commit` would no longer work as an alias. I can't see any particular potential problems, even with rebasing against the channel branches, but it's possible there _is_ some hidden catch.
