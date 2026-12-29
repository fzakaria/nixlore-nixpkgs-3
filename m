From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.11] framework-settings: 1.0.0 -> 1.2.0
Date: Tue, 29 Dec 2026 12:26:59 +0000
Message-ID: <608854.r6544774964@nixpkgs.nixlore.dev>
In-Reply-To: <608854@nixpkgs.nixlore.dev>
References: <608854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608854#pullrequestreview-6544774964
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backporting the maintainers change makes complete sense, and I 100% support it.

Backporting the updates is one of those things that, as I understand the policy, needs to be considered carefully. However, since this package is not a dependency of any other project (even outside of nixpkgs, as far as I'm aware), this should be a relatively safe change. Since it does address significant bugs, it makes sense to me to backport it.

:+1: LGTM

Reviewed-by: LRFLEW <LRFLEW@users.noreply.github.com>
