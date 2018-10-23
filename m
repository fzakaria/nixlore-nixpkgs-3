From: "demyanrogozhin" <demyanrogozhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.2.0 -> 0.17.0.2
Date: Tue, 23 Oct 2018 14:14:54 +0000
Message-ID: <48836.c432264440@nixpkgs.nixlore.dev>
In-Reply-To: <48836@nixpkgs.nixlore.dev>
References: <48836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48836#issuecomment-432264440
X-GitHub-Login: demyanrogozhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that running benchmarks during Hydra build doesn't make much sense. But I suggest to keep the tests enabled unless they take so much time that Hydra builds time out. Is that the case here?

Yes, it takes time. I trying to reduce build time as much as possible, because in parallel PR for particl-qt all builds timed out (even on x86_64): #46760

I have no clue how to speed-up compilation or prevent Hydra from timeout...
Kindly appreciate your advice)
