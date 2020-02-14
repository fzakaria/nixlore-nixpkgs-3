From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkFarmFromDrvs: Add a trivial builder to create a linkFarm from a list of derivations
Date: Fri, 14 Feb 2020 04:52:35 +0000
Message-ID: <70154.c586097216@nixpkgs.nixlore.dev>
In-Reply-To: <70154@nixpkgs.nixlore.dev>
References: <70154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70154#issuecomment-586097216
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Reorganizing the functions is a good idea.

I just added a new commit that reorders the functions in this file, adds an example output for `symlinkJoin` and `linkFarm`, and adds some documentation that explains the difference between `symlinkJoin` and `linkFarm`.

I think this should be ready for a final review and hopefully a merge-in.
