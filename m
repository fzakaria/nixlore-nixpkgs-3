From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.03] mongodb: update
Date: Sun, 29 Mar 2020 01:59:31 +0000
Message-ID: <83628.c605545862@nixpkgs.nixlore.dev>
In-Reply-To: <83628@nixpkgs.nixlore.dev>
References: <83628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83628#issuecomment-605545862
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (@worldofpeace I may be wrong, but did you mention that you'd prefer to only backport mongodb 3.4.24? In that case I'd remove 3.6/4.0 from this PR. I just added all of it for now as it was rather tight coupled due to the package split :))

I did mention to backport the most minimal upgrade because we are already frozen.
And that's just to avoid additional fixes because the audit for `3.4.10 -> 4.0.4` is much bigger than what is actually minimally required which you mentioned would be `3.4.24`.
But I'm open to second opinions on this because I don't know the semantics of the versioning here, or know anything about mongodb (I what would be a good practical application of best practices)
