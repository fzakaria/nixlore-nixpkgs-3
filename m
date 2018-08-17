From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Fri, 17 Aug 2018 11:33:28 +0000
Message-ID: <45105.c413837948@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-413837948
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had previously rebased this on staging but hadn't actually tried building it after the rebase. I've rebased it on master again because it fails to build a lot more than just the initrd on current staging. Unfortunately this brings in a bunch of unrelated commits... And this also means a bunch of extra people got requested for review :man_facepalming: sorry!
