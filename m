From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update tweepy and chardet Python modules
Date: Sun, 10 Jan 2016 22:37:44 +0000
Message-ID: <12286.c170400394@nixpkgs.nixlore.dev>
In-Reply-To: <12286@nixpkgs.nixlore.dev>
References: <12286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12286#issuecomment-170400394
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `turses` requires `tweepy == 3.3.0` (and as seen on their GitHub [1](https://github.com/dialelo/turses/commits/master) it really wants `3.1.0`). What do we do in those cases?

EDIT: I'll ask the one who needed the package update if `tweepy 3.1.0` would suffice,
