From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Sun, 13 Mar 2016 00:37:15 +0000
Message-ID: <13819.c195839153@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195839153
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have one big thing (that may fail) in mind and I hope that I find some time to challenge it next week. I want to start from the roots and extract all `goPackages` from `all-packages.nix`, then automatically create separate derivations for all of them with some format of declaring its dependencies (json,nix,..). I hope that I could merge the same dependecies from different top level projects to make final `go-packages.{nix|json}` then.

But I also agree with @cstrahan that the perfect is the enemy of the good. So if this PR could help us to update current packages quickly, I would merge it. As @cstrahan said it won't make it harder to update packages by hand but gives us a possibility to automate updates.
