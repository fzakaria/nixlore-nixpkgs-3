From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 14:23:27 +0000
Message-ID: <21243.c272627209@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-272627209
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this changes are good, and should be merged, and if possible before they bit-rot once more.
I fixed the documentation issue reported by @domenkozar , but I have not yet made a tool to handle repository under `~/.nixpkgs/overlay`, because I do not think this is yet necessary to enforce such thing yet.

I think having a tool would be better once this feature is getting more adoptions from users and companies.  Then we can standardize what layout of overlay repositories should be.

Concerning having a native speaker reviewing the documentation, I did not got any answer from @domenkozar.  Maybe @zimbatm could do the review of the documentation?
