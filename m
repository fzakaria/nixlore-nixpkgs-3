From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: move para about service rename to 19.09 changelog
Date: Fri, 22 Mar 2019 18:18:35 +0000
Message-ID: <57938.c475727873@nixpkgs.nixlore.dev>
In-Reply-To: <57938@nixpkgs.nixlore.dev>
References: <57938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57938#issuecomment-475727873
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH, I don't think the symlink workaround has had enough people trying this out - I did try the symlink workaround 4 days ago, then we merged the PR, after the original PR was laying around untouched for 2 months.
So I don't think there's too much pressure on getting this in for 19.03 still.

Better shift it to 19.09, and be safe it doesn't break things so short before the release.
If @lheckemann decides otherwise, we can still move changelogs around, but let's reflect to how things currently are in master.
