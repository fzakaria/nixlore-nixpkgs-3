From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Organize KDE packages correctly
Date: Mon, 27 Feb 2017 17:58:48 +0000
Message-ID: <23239.c282798193@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239#issuecomment-282798193
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested evaluation locally, everything looks good. I also rebuilt everything KDE-related (thanks @grahamc and @copumpkin!). For some reason, I had difficulty getting `nox-review` to work on the test box, so there may be a few packages that are not OK with the Qt 5.6 to Qt 5.7 upgrade. I'm checking that now, but I can cherry-pick fixes as needed; it would be best to get Hydra on this ASAP.
