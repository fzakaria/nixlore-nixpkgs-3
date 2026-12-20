From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: remove
Date: Sun, 20 Dec 2026 00:05:46 +0000
Message-ID: <595497.r6427162369@nixpkgs.nixlore.dev>
In-Reply-To: <595497@nixpkgs.nixlore.dev>
References: <595497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595497#pullrequestreview-6427162369
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220000546.prG0K0hQvorf3_8egKsTA9Jp2XkZkdb0yDdxY0HTBlU@z>

Approved.

Doesn't look like there are takers.

So i guess let's do this then.

Drop looks okay to me. Tested that the `mkRemovedOptionModule` and the `throw` both do their thing and checked that it looks like there don't seem to be leftovers othere then what's necessary.

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
