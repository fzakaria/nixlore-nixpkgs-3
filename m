From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: crashed plasmashell gets restarted without wrapper
Date: Wed, 15 Apr 2020 03:55:47 +0000
Message-ID: <80550.c613801571@nixpkgs.nixlore.dev>
In-Reply-To: <80550@nixpkgs.nixlore.dev>
References: <80550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80550#issuecomment-613801571
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, you found how it works! (sidenote; do you happen to know much about kde internals or did you go searching for this?)

I don't know enough to advocate for a specific solution in any direction, but does the wrapper need to be passed or can it just call it's executable name and use PATH?
