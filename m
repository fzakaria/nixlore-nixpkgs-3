From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Fri, 31 Jan 2020 14:32:06 +0000
Message-ID: <78628.c580756854@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-580756854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I incorporated all that's been discussed now, I think.  Also minor fixes/improvements were added, and the git history was cleaned up.  I'm using the service already, as usual.

All the namings (users, paths) should be the same now as in other distributions and (upstream) docs.  I kept the `services.kresd` name, as I'm not aware of any equivalent elsewhere anyway &ndash; but it would be cheap to change (compatible).
