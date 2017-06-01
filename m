From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Thu, 01 Jun 2017 13:01:50 +0000
Message-ID: <20271.c305486205@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#issuecomment-305486205
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed review and the precise advices, you are always very helpful!
I added the requested changes.

Next step is to use extended option types for `desktopManagers` and `windowManagers` to have a consistent xserver configuration.
As making a dedicated PR for each would result in some noise for `unstable` users, I propose to extend the scope of this PR so it contains `desktopManager` and `windowManager` too.

It will also make it easier to document the whole changes and check that all the tests are passing.

I will request another review when everything ready.
