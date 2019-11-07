From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove sqlite patch from sqlite-replication as it's incompatible
Date: Thu, 07 Nov 2019 21:21:00 +0000
Message-ID: <72997.c551269637@nixpkgs.nixlore.dev>
In-Reply-To: <72997@nixpkgs.nixlore.dev>
References: <72997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72997#issuecomment-551269637
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I thought it will be "easy fix", because I assumed that `sqlite-replication` is vastly different and does not have `sqlite3.c` at all.

However, as it's getting more complex, I won't have time (at this moment, at least) to dive deeper into this issue. It will be best for original author to fix it, as he (or she) will be best aware about why choices like `no-amalgamations` were made.
