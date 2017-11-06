From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.5.0 -> 27.6.0
Date: Mon, 06 Nov 2017 15:00:00 +0000
Message-ID: <31319.c342174281@nixpkgs.nixlore.dev>
In-Reply-To: <31319@nixpkgs.nixlore.dev>
References: <31319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31319#issuecomment-342174281
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might it be worth it to step up the build sandbox size on Travis CI?

I might theorize that [the 2GiB build zone](https://travis-ci.org/NixOS/nixpkgs/jobs/298015578#L489) is leading to the [`Fatal error…No space left on device`](https://travis-ci.org/NixOS/nixpkgs/jobs/298015578#L5721) causing these builds to fail. Pale Moon is a pretty huge browser.
