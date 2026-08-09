From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:29:16 +0000
Message-ID: <550761.c5231768040@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-5231768040
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809132916.X1CCQ2xD-TKAdhJu-vmL2RnGpIy-iqvUiGmrHnJgMKM@z>

Thanks for the thorough review.

Running out of steam for today, so I'm just addressing a few points at the moment.

> Nice work! I wonder whether in general, we should export these cross compilation flags so you won't have to repeat them so many times.. What do you think?

How would you suggest I implement this? I don't like the repetition either, but especially with the references of modules to their own native package I don't know how to do it. Should it be a `setupHook` of some sort?

I will refrain from implementing your suggestions `cmakeFlags` ordering in case they all get wiped anyway.
