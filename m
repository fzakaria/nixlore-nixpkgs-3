From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement permittedUnfreePackages
Date: Wed, 13 Feb 2019 14:24:29 +0000
Message-ID: <55674.c463217484@nixpkgs.nixlore.dev>
In-Reply-To: <55674@nixpkgs.nixlore.dev>
References: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674#issuecomment-463217484
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The insecure case sets a precedent that predicate overrides package list.

We might consider saying that the predicate and the package list are joined via «or» (I hope we make the same decision everywhere)
