From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Thu, 20 Aug 2026 11:32:07 +0000
Message-ID: <550225.c5355278259@nixpkgs.nixlore.dev>
In-Reply-To: <550225@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#issuecomment-5355278259
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260820113207.53Jmv0WTga-SZlSTS3UFRKf-FkPyiGk7yB6TJVbDB_w@z>

Regarding ai policy, the commit message should have an 'Assisted-by: Claude:xxx' trailer. Also, and sorry not to have caught that earlier,  building from source is preferred over fetching from pypi, if possible.

> Packaging it for Nix is actually what surfaced two real upstream bugs, which I fixed in 0.4.3 before opening this.

Nice !
