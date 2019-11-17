From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: add scalapack libraries to output
Date: Sun, 17 Nov 2019 22:37:31 +0000
Message-ID: <73227.r318050140@nixpkgs.nixlore.dev>
In-Reply-To: <73227@nixpkgs.nixlore.dev>
References: <73227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73227#pullrequestreview-318050140
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think having a whitelist of RPMs to include -- as we're currently doing -- is preferable to including everything.  It's relatively easy to add more if people need it, and there are many packages unlikely to be used.

I might `:sort` the list though.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
