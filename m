From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Sun, 17 Feb 2019 18:40:53 +0000
Message-ID: <55933.c464493091@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-464493091
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just drop pygmentex from texlive

But there is the accompanying latex style file, which needs to be visible by latex and friends.
