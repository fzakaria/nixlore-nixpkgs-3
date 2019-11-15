From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: mark as not broken
Date: Fri, 15 Nov 2019 11:15:56 +0000
Message-ID: <69870.c554321037@nixpkgs.nixlore.dev>
In-Reply-To: <69870@nixpkgs.nixlore.dev>
References: <69870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69870#issuecomment-554321037
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this was merged in after the branchoff, but before the release, and nobody did "backport" it to 19.09.
I just checked out `release-19.09` - it is still marked as broken there. Do you want to give it a try if this PR can just be `cherry-pick -x`-ed on that branch and unbreaked there, too?
