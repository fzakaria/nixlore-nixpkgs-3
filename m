From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsc-lite-not-found - alioth.debian.org decommissioned:
Date: Mon, 11 Jun 2018 00:39:30 +0000
Message-ID: <41790.c396094961@nixpkgs.nixlore.dev>
In-Reply-To: <41790@nixpkgs.nixlore.dev>
References: <41790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41790#issuecomment-396094961
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `staging` branch, we fixed this by continuing to track Debian over at their new gitlab location: https://github.com/NixOS/nixpkgs/pull/41759/commits/c256347ceea6c0434fd755e8c8fb5f6a7df620d6

Either way is probably fine, but this likely going to cause a merge conflict on staging -> master.  The ticket for the other resolutions on this is [here](https://github.com/NixOS/nixpkgs/issues/39927).
