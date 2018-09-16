From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Sun, 16 Sep 2018 19:45:39 +0000
Message-ID: <46577.c421820754@nixpkgs.nixlore.dev>
In-Reply-To: <46577@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#issuecomment-421820754
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it builds locally for me, but it looks like there's an included `bin/tsplot` which requires some more work. It looks like it might be sufficint to wrap it with a python interpreter that has matplotlib available. Are you up for doing this? Otherwise I think the binary should be removed.
