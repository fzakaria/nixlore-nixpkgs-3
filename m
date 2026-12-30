From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/unsynapsed: init
Date: Wed, 30 Dec 2026 17:34:19 +0000
Message-ID: <609488.c8229170109@nixpkgs.nixlore.dev>
In-Reply-To: <609488@nixpkgs.nixlore.dev>
References: <609488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609488#issuecomment-8229170109
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're adding here a new nixos module and therefore you'll need to add an entry into the release notes, as mentioned earlier.

My bad, added a release note.

> One thing I overlooked in the package is adding a `udevCheckHook`, so please add that the next time the package is updated.

Will send a fix for this afternoon

> Wouldn't the vendorID be only one, or a few? Should we have data validation on this?

Yes, unless the project decides to support more devices, Razer to use a new vendorID, or a copy-cat releases compatible-enough devices.

I'm using Razers vendorId as the default and probably no one would have to specify a different one.
I can drop the option and hard-code Razer's ,but it felt a bit wrong being inflexible here.
