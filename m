From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Sat, 01 Sep 2018 12:53:59 +0000
Message-ID: <23590.c417857783@nixpkgs.nixlore.dev>
In-Reply-To: <23590@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#issuecomment-417857783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine that nixos-rebuild might check the commit-date of the revision and warn if it's more than 30 days old (for example).  That seems a fairly good approximation without needing to encode the state anywhere, covering your forgetting to use `--upgrade`.   Note that commit-date of a cherry-pick commit is the date it was cherry-picked.
