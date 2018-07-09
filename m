From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: attribute 'linuxPackages_testing_bcachefs' missing
Date: Mon, 09 Jul 2018 16:47:32 +0000
Message-ID: <43253.c403544410@nixpkgs.nixlore.dev>
In-Reply-To: <43253@nixpkgs.nixlore.dev>
References: <43253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43253#issuecomment-403544410
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this was justified or an overzealous bit of cleanup. After all, it's a 4.15 kernel.

Definitely overzealous, bcachefs kernel always lags behind and there's no easy way around it for now.

> this partial revert

Wrong link?

> If you have everything setup to try with a git checkout

Checked out samueldr:fix/revert-bcachefs (#43257), triggered a rebuild with `-I` pointing to it, the problem is gone, a kernel rebuild started. Please merge.
