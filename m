From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: make user configurable
Date: Sun, 25 Aug 2019 14:20:58 +0000
Message-ID: <67393.r279338671@nixpkgs.nixlore.dev>
In-Reply-To: <67393@nixpkgs.nixlore.dev>
References: <67393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67393#pullrequestreview-279338671
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@aanderse I get the possible footgun, but the use-case also seems valid to me. And since there's already plenty of examples of this in nixpkgs, I think there's no use in selectively applying a new policy here. Maybe documentation improvements could help.

So I'm in favor of merging. If you don't disagree. Thanks @pstch for the extensive review!

Reviewed-by: timokau <timokau@users.noreply.github.com>
