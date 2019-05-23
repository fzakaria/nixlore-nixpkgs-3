From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop: bumps for 19.03
Date: Thu, 23 May 2019 17:19:13 +0000
Message-ID: <61886.c495307897@nixpkgs.nixlore.dev>
In-Reply-To: <61886@nixpkgs.nixlore.dev>
References: <61886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61886#issuecomment-495307897
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't aware signal-desktop clients have an expiration date. Maybe we should add this in a comment in the derivation somewhere.

Good idea. I'll have a look at this for the next update (maybe I could automate it and use it for reminders as well).

> I added a nixos vm test in #61916, that does OCR on the "Link your phone to Signal Desktop" message

Thanks :)

> Assuming you already tested basic functionality on unstable and the vm test on 19.03 passed, I'd consider it highly unlikely this will break in other major ways. But whatever workflow works for you best :-)

I also think that it's safe to assume that the backport works, if it doesn't crash during the launch due to incompatible dependencies or other problems.
