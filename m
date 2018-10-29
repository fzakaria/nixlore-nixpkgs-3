From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.6.0 -> 3.6.1
Date: Mon, 29 Oct 2018 23:08:11 +0000
Message-ID: <49243.c434113754@nixpkgs.nixlore.dev>
In-Reply-To: <49243@nixpkgs.nixlore.dev>
References: <49243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49243#issuecomment-434113754
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested, works fine, and doesn't break a thing. :+1:
As this is a security-critical release (see [the changelog](https://matomo.org/changelog/matomo-3-6-1/)), we should backport this to 18.09. @timokau could you please take care of that?
