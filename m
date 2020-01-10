From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 17:30:41 +0000
Message-ID: <77444.c573130350@nixpkgs.nixlore.dev>
In-Reply-To: <77444@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#issuecomment-573130350
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> related commits should probably be squashed, not really sure where to draw the line on the module commits, but 17 commits seems excessive if this is likely to be backported

-1 to squashing any of it. Would make it much more difficult to see what had changed.

I think it’s probably not worth backporting. There are security implications, but this is a big, breaking change, and it’s been like this for months…
