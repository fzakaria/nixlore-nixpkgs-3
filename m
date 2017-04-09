From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run xpra using Xdummy in parallel with desktop X environment
Date: Sun, 09 Apr 2017 03:35:33 +0000
Message-ID: <24652.c292761483@nixpkgs.nixlore.dev>
In-Reply-To: <24652@nixpkgs.nixlore.dev>
References: <24652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24652#issuecomment-292761483
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New module will have to be made for that use case. something like
> `service.xpra.enable`, these are two different use cases. One is display
> manager and other is xpra that attaches to existing display manager. 

The latter is my usecase as well. I was trying to figure out how to use
xpra in nixos with an existing display manager and I couldn't get it
working, I ran into the same issues.

👍 for a `service.xpra`. Thanks if you get around to adding this!
