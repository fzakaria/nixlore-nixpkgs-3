From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: wrap unconditionally; strip
Date: Fri, 24 Jan 2020 20:01:18 +0000
Message-ID: <78372.c578279533@nixpkgs.nixlore.dev>
In-Reply-To: <78372@nixpkgs.nixlore.dev>
References: <78372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78372#issuecomment-578279533
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  If you were worried about exec overhead, surely you wouldn't be using execline, where literally every operation adds another exec?

That’s a good counterargument.
