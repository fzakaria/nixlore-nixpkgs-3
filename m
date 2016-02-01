From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Mon, 01 Feb 2016 08:16:02 +0000
Message-ID: <12548.c177835508@nixpkgs.nixlore.dev>
In-Reply-To: <12548@nixpkgs.nixlore.dev>
References: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548#issuecomment-177835508
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer a different solution than tags. The branches could be created like one merge commit per channel release (--no-ff).  The date of the merge would be the date of the channel release, so we could use references like `nixos-unstable@{1 month 2 weeks 3 days 1 hour 1 second ago}` (see `man gitrevisions`).
