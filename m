From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Mon, 05 Dec 2016 08:16:39 +0000
Message-ID: <20794.c264791970@nixpkgs.nixlore.dev>
In-Reply-To: <20794@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#issuecomment-264791970
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tindzk you update two separate functions, so we need two commits. The version increments are also different for each. We typically also include only releases, not RC's.

@jyp it was originally added for 2.7 so we won't break that.

@teh @anderspapitto you've updated tensorflow is in the past. Comments?

Finally, these two packages need a maintainer.
