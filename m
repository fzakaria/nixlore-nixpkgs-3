From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Sat, 14 Mar 2020 16:41:15 +0000
Message-ID: <82453.r374738034@nixpkgs.nixlore.dev>
In-Reply-To: <82453@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#pullrequestreview-374738034
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it's good we add these type of tests. Note it needs some fixing because now it will always execute with `python3`, even when testing e.g. `pypy`.
