From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamrt trying to use a missing setup.sh
Date: Tue, 16 Apr 2019 20:49:33 +0000
Message-ID: <59326.c483837699@nixpkgs.nixlore.dev>
In-Reply-To: <59326@nixpkgs.nixlore.dev>
References: <59326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59326#issuecomment-483837699
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it required to backport for 19.03?

I think so, yes.  Totally forgot that the system where I encountered it was running 19.03.
