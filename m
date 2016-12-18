From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdoom: Fix typo from 1cc9d9ef2ce80dee5c8f2ef9f8ae20ae76337d73
Date: Sun, 18 Dec 2016 17:37:12 +0000
Message-ID: <21254.c267834735@nixpkgs.nixlore.dev>
In-Reply-To: <21254@nixpkgs.nixlore.dev>
References: <21254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21254#issuecomment-267834735
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a good way might be to split tests. One tries to build everything (and is judged with a grain of salt like current Travis tests) and the other just does full evaluation of packages themselves and `meta`. I thought that we already do that since Travis has two tests, but I have often seen the first one (which I supposed to be evaluation) downloading and building things -- that's why I more or less stopped being attentive to it with time, too (and relied on me running them by hand).

Fixing this would be a good first step but I'm sure that has been thought of before. Whom can we ask about current Travis state?
