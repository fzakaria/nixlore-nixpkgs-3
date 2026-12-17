From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch: 3.5.0 -> 3.10.1
Date: Thu, 17 Dec 2026 18:01:40 +0000
Message-ID: <603831.c7815599741@nixpkgs.nixlore.dev>
In-Reply-To: <603831@nixpkgs.nixlore.dev>
References: <603831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603831#issuecomment-7815599741
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note `opensearch` has no maintainers, so perhaps you may want to become a maintainer, @kyle-bookbub.

I've opened https://github.com/NixOS/nixpkgs/pull/603866, which adds support for automatic PRs (provided the build works when updated) via @r-ryantm. This package did not have any support for an `updateScript` before, due to custom logic needed.

If we can merge this PR (I'll approve it, but I'm a maintainer, not a committer) and https://github.com/NixOS/nixpkgs/pull/603866, then we can hopefully keep OpenSearch updated in future.
