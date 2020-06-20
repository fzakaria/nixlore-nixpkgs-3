From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sidequest: 0.10.2 -> 0.10.4, fix file picker
Date: Sat, 20 Jun 2020 18:32:26 +0000
Message-ID: <87225.c647030818@nixpkgs.nixlore.dev>
In-Reply-To: <87225@nixpkgs.nixlore.dev>
References: <87225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87225#issuecomment-647030818
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the 0.10.4 code.

I see, sorry for the confusion. Didn't expect it to still be released on Github

I think the correct way of doing this would be introducing another version of the package (one, which would track latest closed-source updates and one, which would just be locked on `0.10.4`)

That said I also prefer staying on the open-source version software - perhaps we could file an issue about this, so in case someone wants to use the up-to-date version - they would know what to do?
