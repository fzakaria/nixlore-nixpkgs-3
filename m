From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Thu, 04 Jun 2020 20:46:32 +0000
Message-ID: <70474.c639107515@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-639107515
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the discussion above, I thought it might be worth mentioning [ticket 29141](https://trac.sagemath.org/ticket/29141). Apparently, support for python2 will be removed in sage9.2. So, once 9.2 is released, we shouldn't experience the same issues upgrading sage.
