From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alot: Use bundled theme files
Date: Sun, 19 Jul 2020 10:25:05 +0000
Message-ID: <85607.r451118544@nixpkgs.nixlore.dev>
In-Reply-To: <85607@nixpkgs.nixlore.dev>
References: <85607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85607#pullrequestreview-451118544
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this PR successfully.

Without the `XDG_DATA_DIRS` environmental variable, `alot` now checks at the correct location within the nix store for theme files.

Sorry for this delay, btw. It would also be nice for further PRs to briefly explain the effects of the proposed changes.

Reviewed-by: oxzi <oxzi@users.noreply.github.com>
