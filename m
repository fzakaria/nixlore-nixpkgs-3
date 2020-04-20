From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 20 Apr 2020 19:00:29 +0000
Message-ID: <66277.c616747447@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-616747447
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As somebody who doesn't know Hydra very well: What is the _reason_ for this output limit? Can it be changed?

Split-outputs, separate debug info and so on may all be very good ideas from the perspective that it'd allow people to depend on less if they need less, but it seems clear that both profiling and debug info are very useful (and necessary for some workflows), so there probably isn't some magic solution.
