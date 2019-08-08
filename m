From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stuck trying to add a binary cache
Date: Thu, 08 Aug 2019 07:36:02 +0000
Message-ID: <64359.c519404831@nixpkgs.nixlore.dev>
In-Reply-To: <64359@nixpkgs.nixlore.dev>
References: <64359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64359#issuecomment-519404831
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of completeness, but with the caveat that you probably don't really want to do this, you can disable signature checking completely using `--option require-sigs false`.

Closing, as the issue is resolved AFAIU.
