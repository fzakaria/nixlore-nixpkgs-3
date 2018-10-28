From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.isStorePath: fix `false` result when given a path object
Date: Sun, 28 Oct 2018 09:46:43 +0000
Message-ID: <48744.r169085238@nixpkgs.nixlore.dev>
In-Reply-To: <48744@nixpkgs.nixlore.dev>
References: <48744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48744#pullrequestreview-169085238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Judging from the duplicate test case, it seems that the intent was indeed to allow paths. Within nixpkgs, it is only used in `lib.types.package`.

This looks like an improvement to me.

Reviewed-by: roberth <roberth@users.noreply.github.com>
