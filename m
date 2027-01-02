From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: only copy the included Nixpkgs release notes
Date: Sat, 02 Jan 2027 03:35:11 +0000
Message-ID: <610211.r6587821570@nixpkgs.nixlore.dev>
In-Reply-To: <610211@nixpkgs.nixlore.dev>
References: <610211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610211#pullrequestreview-6587821570
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM after spending a while figuring out what on earth is going on. For those also confused, and for more context, see #363755.

I'm a bit surprised `rl-2505.section.md` is required *at all* for a non-25.05 build?

Let's see if anyone in @NixOS/documentation-team knows what's up here and can also stamp, but may need @fricklerhandwerk...

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
