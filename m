From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge nixpkgs-channels repo into nixpkgs
Date: Tue, 15 Oct 2019 11:21:35 +0000
Message-ID: <71176.c542164476@nixpkgs.nixlore.dev>
In-Reply-To: <71176@nixpkgs.nixlore.dev>
References: <71176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71176#issuecomment-542164476
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a slightly related UX issue, it's unfortunate that we have *tags* named `19.03` etc. in the repo. This could cause people to inadvertently use a ref that doesn't get updates (e.g. `nixpkgs/19.03` when they actually mean `nixpkgs/nixos-19.03`). IMHO we should rename the tags to something like `19.03-initial`.
