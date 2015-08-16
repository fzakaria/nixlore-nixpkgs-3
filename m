From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm: add the platform and helpful scripts
Date: Sun, 16 Aug 2015 06:35:23 +0000
Message-ID: <9233.c131495146@nixpkgs.nixlore.dev>
In-Reply-To: <9233@nixpkgs.nixlore.dev>
References: <9233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9233#issuecomment-131495146
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also paging
- @agrafix wrt `elm-bridge`
- @JoeyEremondi wrt `elm-core-sources` / `elm-build-lib`
- @JustusAdam wrt `elm-init`.

I just noticed your packages was also marked broken in https://github.com/NixOS/nixpkgs/commit/9e7ce5bff5758065a7b2bca58d15dc68ce31864d#diff-8f392bd0e4fd42a66d9e0cd4901ec287R919. Are they deprecated?

I'm sure some of these are still actively maintained on Hackage (not part of the Elm platform). `elm-bridge` was just announced the other day.

These all depend on deprecated packages, so I'm guessing it's safe to mark deprecated:
- @kylcarte wrt `snap-elm` (not included in the commit, but is probably broken)
- @tazjin wrt `elm-yesod`
- @maxsnew wrt `hakyll-elm`

Please mark as deprecated on Hackage if you don't mind.
