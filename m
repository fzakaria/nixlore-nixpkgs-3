From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: Review installation upgrade warning wording
Date: Fri, 10 Apr 2020 16:57:50 +0000
Message-ID: <84849.c612120522@nixpkgs.nixlore.dev>
In-Reply-To: <84849@nixpkgs.nixlore.dev>
References: <84849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84849#issuecomment-612120522
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing we cannot really do is stop a fresh install of 17 if
there was no previous install, as it cannot be detected. That makes a
useless upgrade forced for new users with old state versions.

I'm pretty sure that this issue will reappear. What if Nextcloud 19 and 20 is available before 20.09? Then we'd have to take extra-care of folks being on Nextcloud 17.

Apart from that, this is "just" warning that doesn't keep you from deploying.

> It is also important to state that they must set their package to
Nextcloud 18, as future upgrades to Nextcloud will not allow an uprade
from 17!

I think this is already done by noting that it's not possible to skip multiple major-versions when upgrading.

> I assume future warning messages will exist specifically stating what to
do to go from 18 to 19, then 19 to 20, etc...

Yes. I even noted this in the manual btw :)
