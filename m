From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: add linux 3.12-rc2
Date: Wed, 25 Sep 2013 11:32:45 +0000
Message-ID: <1010.c25079007@nixpkgs.nixlore.dev>
In-Reply-To: <1010@nixpkgs.nixlore.dev>
References: <1010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1010#issuecomment-25079007
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against a SUID sandbox implementation. Indeed that's very useful for pre-3.12 users.
But since @offlinehacker wanted to add an extra kernel flavour for USER_NS support anyway (we have no rules against that), I think that in this case, having 3.12 a little early (as a rc) is a nicer solution.
