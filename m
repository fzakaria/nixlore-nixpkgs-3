From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line on Nixos
Date: Thu, 28 Jun 2018 12:05:15 +0000
Message-ID: <23655.c401012025@nixpkgs.nixlore.dev>
In-Reply-To: <23655@nixpkgs.nixlore.dev>
References: <23655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23655#issuecomment-401012025
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm interesting.

So is there some change to the `postgresql` package that we could make to tell it the equivalent of what `pathsToLink` does, so that just running `initdb` works out of the box, as other commands in `systemPackages` do?
