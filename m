From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Sun, 11 Aug 2019 13:02:38 +0000
Message-ID: <66187.c520226866@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-520226866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I'm glad that we could help you and found the cause of your issue!

Regarding the user-services issue: this is indeed a general issue that can't be simply fixed as the way how these services are structured slightly differs from the way how systemd manages system-wide services (at least about a year ago when I had a closer look at the problem), so this would be definitely a non-trivial change.

As we found the actual issue here, I guess that we can close this @l0b0, right?
