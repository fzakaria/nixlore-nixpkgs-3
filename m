From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Haskell GHC 8.0.1-rc4 configuration updates
Date: Tue, 03 May 2016 11:17:37 +0000
Message-ID: <15167.c216499113@nixpkgs.nixlore.dev>
In-Reply-To: <15167@nixpkgs.nixlore.dev>
References: <15167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15167#issuecomment-216499113
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a little concerned about all those overrides that pin our package version to a specific
> Git version. Who is going to remove that override after the update has been released?

All the overrides are to `master` branches of the respective upstreams -- so once a newer version is released, the overrides are supposed to go.

Now, the question is -- how do we track the version that obviates the override?

Will you deem it acceptable, if I document the version which /doesn't/ have the fix (since I cannot foresee the version under which upstream's `master` is going to be released)?

> This would a lot easier if we had upstream tickets to follow,

These issues are already fixed in upstream `master` branches, so the tickets are.. well, obviated.

> at least, but as it is this feels like a maintenance nightmare,
> especially considering the total lack of documentation for any of those changes,
> i.e. I have no clue why those overrides are necessary in the first place.

Please, let me know how you feel about the ideas above..
